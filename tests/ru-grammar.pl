use strict;
use warnings;
use utf8;
use open qw(:std :encoding(UTF-8));
use Template;
use File::Find;
# Run from the package root with Perl and Template Toolkit.
# Compile the complete locale. Render selected blocks with fixture data,
# without loading Bugzilla, its database or its application-specific hooks.
my $lang=shift||'ru-RU';
my $root="template/$lang/default";
my $tt=Template->new({FILTERS=>{none=>sub { return $_[0] }},PRE_CHOMP=>1,TRIM=>1,EVAL_PERL=>1,ENCODING=>'utf8',INCLUDE_PATH=>$root});
sub readfile {open my $f,'<:encoding(UTF-8)',shift or die $!;local $/;return <$f>}
my ($ok,$fail)=(0,0);
find({no_chdir=>1,wanted=>sub {
 return unless -f $_ && m{/template/\Q$lang\E/default/.*\.tmpl\z};
 my $text=readfile($_);
 eval{$tt->context->template(\$text);1} ? ++$ok : do{++$fail;print "$_: ".substr($@,0,120)."\n" if $fail<5};
}},'./template','./extensions');
print "compile $ok passed $fail failed\n";
my $init=readfile("$root/global/initialize.none.tmpl");$init=~s/\[% USE Hook %\]//;
my $vars=readfile("$root/global/variables.none.tmpl");$vars=~s/\[% Hook.process\("end"\) %\]//;
my $list=readfile("$root/list/list.html.tmpl");$list=~s/^.*?(?=\[% BLOCK num_results %\])//s;
my $tree=readfile("$root/bug/dependency-tree.html.tmpl");$tree=~s/^.*?\[% BLOCK tree_section %\].*?<h3>//s;$tree=~s{</h3>.*}{}s;
my $tags=readfile("$root/bug/tagging.html.tmpl");
sub render {
 my ($source,$v)=@_;my $s=$init.$vars.$source;my $out='';
 $tt->process(\$s,$v,\$out) or die $tt->error;
 $out=~s/<[^>]*>//g;$out=~s/\s+/ /g;$out=~s/^ | $//g;return $out;
}
my $bad=0;my $nchecks=0;
sub check {my ($got,$expected)=@_;++$nchecks;if(index($got,$expected)<0){++$bad;print "FAIL <$got> vs <$expected>\n" if $bad<7}}
for my $n (0..125,211,212,214,221,222,225,1001){
 my $i=$n%100>=11 && $n%100<=14 ? 2 : $n%10==1 ? 0 : $n%10>=2 && $n%10<=4 ? 1 : 2;
 my @ids=(1)x$n;
 my $s=render($list.'[% PROCESS num_results %]',{bugs=>\@ids});
 check($s,$n==0?'Задач не найдено.':$n==1?'Найдена одна задача.':"$n ".(qw(задача задачи задач))[$i].'.');
 for my $mode (1,2){
  for my $hide (0,1){
   my $r=render($tree,{ids=>\@ids,type=>$mode,hide_resolved=>$hide,bugid=>42});
   my $expected=$mode==1 ? 'зависит от ' : 'блокирует ';
   $expected.="$n ";
   $expected.=($mode==1 ? (qw(открытой открытых открытых))[$i] : (qw(открытую открытые открытых))[$i]).' ' if $hide;
   $expected.=$mode==1 ? (qw(задачи задач задач))[$i] : (qw(задачу задачи задач))[$i];
   check($r,$n?$expected.':':($mode==1?'не зависит от других':'не блокирует другие'));
  }
 }
}
my $html=render($tags,{user=>{id=>1,tags=>{test=>1},settings=>{per_bug_queries=>{value=>'on'}}}});
check($html,'Добавить эту задачу в список');check($html,'Удалить эту задачу из списка');
my $form=readfile("$root/search/form.html.tmpl");
my ($roles)=$form=~m{(\[% FOREACH n = \[1, 2, 3\] %\].*?)\[% Hook.process\('email_numbering_end'\)}s;
my ($block)=$form=~m{(\[% BLOCK role_types %\].*?\[% END %\])}s;
die "missing search blocks" unless $roles && $block;
my $labels=render($roles.$block,{field_descs=>{assigned_to=>'Исполнитель',reporter=>'Инициатор',cc=>'Подписчики',commenter=>'Участник обсуждения'},Param=>sub{0}});
check($labels,'Роль: Исполнитель Инициатор Подписчики Участник обсуждения Наставник');
check(render('[% terms.bug_abl %], [% terms.bugs_abl %], [% terms.bugs_obj %]',{}),'задачей, задачами, задачах');
print "$nchecks phrase checks, $bad failures\n";exit 1 if $fail||$bad;
