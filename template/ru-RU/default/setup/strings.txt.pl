# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.
#
# This Source Code Form is "Incompatible With Secondary Licenses", as
# defined by the Mozilla Public License, v. 2.0.

# This file contains a single hash named %strings, which is used by the
# installation code to display strings before Template-Toolkit can safely
# be loaded.
#
# This file is loaded inside a Safe compartment, so keep it as plain package
# data: do not add strict/warnings pragmas or lexical %strings declarations.
#
# Each string supports a very simple substitution system, where you can
# have variables named like ##this## and they'll be replaced by the string
# variable with that name.
#
# Please keep the strings in alphabetical order by their name.

%strings = (
  all_optional_features_require => 'Для всех перечисленных дополнительных возможностей требуются следующие модули:',
  any => 'любая',
  apachectl_failed => 'ПРЕДУПРЕЖДЕНИЕ: не удалось проверить конфигурацию Apache. Это бывает, когда checksetup.pl запускается без прав ##root##. Для диагностики выполните: ##command##
',
  bad_executable => 'Недопустимый исполняемый файл: ##bin##',
  blocklisted => '(в списке блокировки)',
  bz_schema_exists_before_220 => 'Вы обновляетесь с версии старше 2.20, но таблица bz_schema уже существует. Это означает, что при одном из восстановлений дамп mysqldump загрузили поверх существующей базы Bugzilla. Перед восстановлением резервной копии обязательно полностью удалите прежнюю базу.

Удалите базу Bugzilla и восстановите её из копии без таблицы bz_schema. Если это невозможно, в крайнем случае подключитесь к MySQL и удалите таблицу bz_schema.
',
  checking_for => 'Проверка наличия',
  chmod_failed => '##path##: не удалось изменить права доступа: ##error##',
  chown_failed => '##path##: не удалось изменить владельца: ##error##',
  commands_dbd => 'ВЫПОЛНИТЕ ОДНУ ИЗ КОМАНД (в зависимости от используемой СУБД):
',
  commands_optional => 'КОМАНДЫ ДЛЯ УСТАНОВКИ ДОПОЛНИТЕЛЬНЫХ МОДУЛЕЙ:',
  commands_required => 'КОМАНДЫ ДЛЯ УСТАНОВКИ ОБЯЗАТЕЛЬНЫХ МОДУЛЕЙ (выполните их все, затем снова запустите checksetup.pl):
',
  continue_without_answers => 'Для продолжения снова запустите checksetup.pl в интерактивном режиме, без файла ответов. Чтобы продолжить без диалога, задайте ALLOW_UNSAFE_UTF8_CONVERSION равным 1 в файле ответов.
',
  continuing_with_unsafe_utf8_conversion => 'ПРЕДУПРЕЖДЕНИЕ: включён ALLOW_UNSAFE_UTF8_CONVERSION. Преобразование в UTF-8 продолжится без запроса подтверждения.
',
  cpan_bugzilla_home => 'ПРЕДУПРЕЖДЕНИЕ: каталог Bugzilla используется как домашний каталог CPAN.',
  cpanfile_created => 'Создан файл ##file##.',
  db_blocklisted => '
Версия ##vers## сервера ##server## находится в списке блокировки. Подробности см. в примечаниях к выпуску. Вы можете выбрать другую СУБД или версию.
',
  db_enum_setup => 'Настройка значений стандартных раскрывающихся списков:',
  db_maria_on_mysql => '
Вы используете драйвер «mysql», но сервер, к которому подключилась Bugzilla, определил себя как MariaDB ##vers##. Начиная с MariaDB 10.6 этот драйвер несовместим с MariaDB. Для всех версий MariaDB в Bugzilla теперь используется отдельный драйвер.

Задайте в localconfig:

$db_driver = \'mariadb\';

Затем снова запустите checksetup.pl.
',
  db_schema_init => 'Инициализация bz_schema...',
  db_table_new => 'Добавление таблицы ##table##...',
  db_table_setup => 'Создание таблиц...',
  db_too_old => '
Устаревшая версия ##vers## сервера ##server##. Bugzilla требует ##server## версии ##want## или новее. Загрузите и установите более новую версию.
',
  done => 'готово.',
  enter_or_ctrl_c => 'Нажмите Enter для продолжения или Ctrl-C для выхода...',
  error_localconfig_read => 'При чтении файла ##localconfig## произошла ошибка:

##error##

Исправьте ошибку в localconfig. Другой вариант — переименовать файл и снова запустить checksetup.pl для создания нового:

  $ mv -f localconfig localconfig.old
  $ ./checksetup.pl
',
  extension_must_return_name => 'Файл ##file## вернул ##returned##. Расширение должно возвращать своё имя. Число, включая <code>1</code>, для этого не подходит. Подробнее см. документацию Bugzilla::Extension.
',
  file_remove => 'Удаление ##name##...',
  file_rename => 'Переименование ##from## в ##to##...',
  header => '* Bugzilla ##bz_ver##, Perl ##perl_ver##
* Операционная система: ##os_name## ##os_ver##',
  install_data_too_long => 'ПРЕДУПРЕЖДЕНИЕ: некоторые значения столбца ##table##.##column## превышают новый предел в ##max_length## символов. Ниже приведены строки для исправления: сначала значение ##id_column##, затем значение ##column##.

',
  installation_failed => '*** Установка прервана. См. сообщения выше. ***',
  lc_new_vars => 'В этой версии появились переменные, которые могут потребовать настройки для вашей системы. После предыдущего запуска checksetup.pl в ##localconfig## добавлены:

##new_vars##

Отредактируйте ##localconfig## и снова запустите checksetup.pl для завершения установки.
',
  lc_old_vars => 'Следующие переменные больше не используются в ##localconfig## и перенесены в ##old_file##: ##vars##
',
  localconfig_attachment_base => 'При включённом allow_attachment_display вредоносное приложение может получить доступ к вашим cookie или выполнить действия от вашего имени.

Для изоляции приложений укажите для Bugzilla отдельный URL: другое доменное имя, указывающее на этот же экземпляр, но отличное от urlbase.

В URL можно включить %bugid%: при открытии приложения он заменяется номером задачи. Тогда приложения смогут обращаться только к другим приложениям этой же задачи. Все получающиеся доменные имена должны вести на этот экземпляр.
',
  localconfig_canonical_urlbase => 'Канонический префикс всех URL. Например, на тестовом сайте им может служить адрес рабочего сайта.
',
  localconfig_create_htaccess => 'Если веб-сервер — Apache, Bugzilla может создавать файлы .htaccess, закрывающие доступ из интернета к localconfig и другим конфиденциальным файлам. При значении 1 checksetup.pl создаёт недостающие .htaccess. При значении 0 они не создаются.
',
  localconfig_cvsbin => 'Для интеграции с CVS в просмотрщике патчей укажите полный путь к исполняемому файлу cvs.
',
  localconfig_datadog_host => 'Имя узла службы статистики Datadog.',
  localconfig_datadog_port => 'Порт службы статистики Datadog. По умолчанию 8125.',
  localconfig_db_check => 'Проверять ли настройки базы данных при запуске checksetup.pl? С некоторыми сочетаниями сервера и модулей Perl проверка не работает. В таком случае можно попробовать значение 0.
',
  localconfig_db_driver => 'Используемая СУБД. По умолчанию mysql. В каталоге Bugzilla/DB каждому поддерживаемому драйверу соответствует модуль. Имя модуля без «.pm» служит значением этой переменной.
',
  localconfig_db_host => 'DNS-имя или IP-адрес сервера базы данных.
',
  localconfig_db_mysql_ssl_ca_file => 'Путь к файлу PEM со списком доверенных сертификатов центров сертификации SSL. Пользователю веб-сервера нужен доступ на чтение.
',
  localconfig_db_mysql_ssl_ca_path => 'Каталог доверенных сертификатов центров сертификации SSL в формате PEM. Каталог и файлы в нём должны быть доступны пользователю веб-сервера для чтения.
',
  localconfig_db_mysql_ssl_client_cert => 'Полный путь к клиентскому сертификату SSL в формате PEM для предъявления серверу базы данных. Пользователю веб-сервера нужен доступ на чтение.
',
  localconfig_db_mysql_ssl_client_key => 'Полный путь к закрытому ключу клиентского сертификата SSL. Ключ должен быть без пароля и доступен пользователю веб-сервера для чтения.
',
  localconfig_db_mysql_ssl_get_pubkey => 'Получать ли открытый ключ сервера автоматически при подключении? Явное указание ca_file выше обеспечивает более строгую проверку.
',
  localconfig_db_name => 'Имя базы данных. Для Oracle это SID, для SQLite — имя файла базы данных или путь к нему.
',
  localconfig_db_pass => 'Пароль пользователя базы данных Bugzilla. Рекомендуется задать пароль. Если пароль содержит апостроф или обратную косую черту, экранируйте их обратной косой чертой.
',
  localconfig_db_port => 'Если сервер базы данных использует нестандартный порт, укажите его номер. Значение 0 соответствует стандартному порту вашей СУБД.
',
  localconfig_db_sock => 'Только MySQL. Путь к Unix-сокету. Пустое значение означает использование сокета, заданного при сборке MySQL. В большинстве случаев подходит пустое значение.
',
  localconfig_db_user => 'Имя пользователя для подключения к базе данных.',
  localconfig_diffpath => 'Каталог исполняемого файла diff. Его нужно указать, если вы используете сравнение двух патчей в просмотрщике патчей.
',
  localconfig_inbound_proxies => 'Список IP-адресов доверенных прокси. Если подключение возможно только от балансировщика нагрузки, можно указать «*». При этом Bugzilla будет доверять заголовку X-Forwarded-For.
',
  localconfig_index_html => 'Большинство веб-серверов поддерживает index.cgi как индексный файл каталога. Если ваш сервер его не использует, понадобится index.html с перенаправлением на index.cgi. При значении $index_html, равном 1, checksetup.pl создаст его при отсутствии. Существующий index.html не перезаписывается.
',
  localconfig_interdiffbin => 'Для сравнения двух патчей в просмотрщике укажите полный путь к исполняемому файлу interdiff.
',
  localconfig_jwt_secret => 'Секретный ключ для создания JWT. Используйте длинное уникальное значение, отличное от site_wide_secret.
',
  localconfig_logging_method => 'Способ записи ошибок и диагностических сообщений Bugzilla. Настройки берутся из conf/log4perl-{logging_method}.conf. Возможны значения, для которых есть такая конфигурация, например syslog, docker, file или json.
',
  localconfig_memcached_namespace => 'Префикс всех ключей в Memcached.
',
  localconfig_memcached_servers => 'Для включения Memcached укажите один или несколько серверов через пробел в формате имя:порт, например 127.0.0.1:11211.
',
  localconfig_nobody_user => 'Электронный адрес служебного пользователя «nobody». На него, например, могут по умолчанию назначаться задачи.
',
  localconfig_param_override => 'Словарь, с помощью которого BMO переопределяет значения data/params на отдельных веб-серверах. Для ключа со значением undef используется значение из data/params. Переопределять можно только перечисленные ниже ключи.
',
  localconfig_ses_password => 'Пароль для HTTP Basic Authentication перед обработчиком уведомлений SES о недоставке.
',
  localconfig_ses_username => 'Имя пользователя для HTTP Basic Authentication перед обработчиком уведомлений SES о недоставке.
',
  localconfig_setrlimit => 'Объект JSON с именованными константами библиотечной функции C setrlimit(1) в качестве ключей. По умолчанию RLIMIT_AS равен 2 ГиБ.
',
  localconfig_shadowdb_pass => 'Пароль для подключения к теневой базе данных.
',
  localconfig_shadowdb_user => 'Имя пользователя для подключения к теневой базе данных.
',
  localconfig_site_wide_secret => 'Этот ключ служит для создания и проверки зашифрованных токенов, которые обеспечивают защиту Bugzilla от ряда атак. По умолчанию генерируется случайная строка. Храните ключ в секрете и используйте достаточно длинное значение.
',
  localconfig_size_limit => 'Максимальный объём неразделяемой памяти рабочего процесса. При превышении предела процесс завершится.
',
  localconfig_urlbase => 'Общий начальный префикс всех URL.
',
  localconfig_use_suexec => 'Задайте 1, если Bugzilla использует Apache SuexecUserGroup. Это обычная конфигурация на виртуальном хостинге и на серверах с cPanel или Plesk. В Windows этот параметр не используется. При значении 0 checksetup.pl настроит права файлов для обычного веб-сервера. При значении 1 права будут настроены для SuexecUserGroup.
',
  localconfig_webservergroup => 'Имя группы, от которой работает веб-сервер: обычно apache в Red Hat и www-data в Debian/Ubuntu. При включённом use_suexec укажите группу, от которой выполняются CGI-скрипты. В Windows параметр не используется.

Если вы не можете указать группу, допускается пустая строка («»). В этом случае некоторые файлы будут доступны всем локальным пользователям для чтения и записи, что крайне небезопасно. Используйте пустую строку только на тестовом экземпляре, когда иной вариант невозможен. При непустом значении запускайте checksetup.pl от ##root## или от пользователя, входящего в указанную группу.
',
  max_allowed_packet => 'ПРЕДУПРЕЖДЕНИЕ: в конфигурации MySQL значение max_allowed_packet должно быть не меньше ##needed##. Текущее значение: ##current##. Измените его в секции [mysqld].
',
  min_version_required => 'Минимальная требуемая версия: ',
  module_found => 'найдена версия ##ver##',
  module_not_found => 'не найден',
  module_ok => 'в порядке',
  module_unknown_version => 'найден, версия неизвестна',
  modules_message_apache => 'МОДУЛИ APACHE
Некоторые модули Apache расширяют возможности Bugzilla. Их можно включить в httpd.conf или apache2.conf. mod_headers, mod_env и mod_expires обеспечивают обновление браузерного кеша после обновления Bugzilla. mod_rewrite позволяет использовать короткие URL REST API. mod_version позволяет выбирать правила .htaccess для Apache 2.2 и 2.4. Включите следующие модули:
',
  modules_message_db => 'ДОСТУП К БАЗЕ ДАННЫХ
Для доступа к базе Bugzilla нужен модуль DBD вашей СУБД. Команда для его установки приведена ниже.
',
  modules_message_optional => 'ДОПОЛНИТЕЛЬНЫЕ МОДУЛИ
Для работы Bugzilla эти модули Perl необязательны. Их актуальные версии добавляют новые возможности. Ниже перечислены отсутствующие модули и функции, которые они включают. За таблицей следуют команды установки.
',
  modules_message_required => 'ОБЯЗАТЕЛЬНЫЕ МОДУЛИ
Некоторые необходимые модули Perl отсутствуют или устарели. Команды установки приведены ниже.
',
  mysql_index_renaming => 'Предстоит переименование старых индексов. Ожидаемая продолжительность в минутах: ##minutes##. После начала процесс нельзя прерывать. Для отмены нажмите Ctrl-C сейчас. Ожидание 45 секунд...
',
  mysql_innodb_disabled => 'В MySQL отключён InnoDB. Для работы Bugzilla он необходим. Включите InnoDB и снова запустите checksetup.pl.
',
  mysql_innodb_settings => 'Для Bugzilla требуются следующие параметры MySQL InnoDB:
innodb_file_format = Barracuda
innodb_file_per_table = ON
innodb_large_prefix = ON
',
  mysql_row_format_conversion => 'Преобразование таблицы ##table## в формат строк ##format##.',
  mysql_utf8_conversion => 'ПРЕДУПРЕЖДЕНИЕ: предстоит перевод таблиц в UTF-8 для корректного хранения и сортировки символов разных языков. Данные в другой кодировке будут УДАЛЕНЫ. Если такие данные могут присутствовать, нажмите Ctrl-C сейчас и перекодируйте их с помощью contrib/recode.pl. Перед продолжением сделайте резервную копию базы. Операция затрагивает все таблицы, в том числе не относящиеся к Bugzilla.

Если вы когда-либо использовали версию до Bugzilla 2.22, настоятельно рекомендуется остановить checksetup.pl СЕЙЧАС и выполнить contrib/recode.pl.
',
  no_checksetup_from_cgi => '<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01//EN" "http://www.w3.org/TR/html4/strict.dtd">
<html lang="ru"><head><title>Запускайте checksetup.pl из командной строки</title></head><body><h1>Запускайте checksetup.pl из командной строки</h1><p>Этот скрипт нельзя выполнять в браузере. Для установки или обновления Bugzilla запустите его в командной строке (например, через <tt>bash</tt> или <tt>ssh</tt> в Linux либо в <tt>cmd.exe</tt> в Windows) и следуйте подсказкам.</p><p>Подробнее об установке см. в <a href="https://www.bugzilla.org/docs/">официальной документации Bugzilla</a>.</p></body></html>
',
  no_such_module => 'На CPAN нет модуля Perl с именем ##module##.',
  patchutils_missing => 'Чтобы сравнивать два патча, установите patchutils и модуль Perl PatchReader. Сайт patchutils:

    http://cyberelk.net/tim/patchutils/
',
  template_precompile => 'Предварительная компиляция шаблонов...',
  template_removal_failed => 'ПРЕДУПРЕЖДЕНИЕ: не удалось удалить каталог «##template_cache##». Он перемещён в «##deleteme##». Для освобождения дискового пространства удалите его вручную.
',
  template_removing_dir => 'Удаление ранее скомпилированных шаблонов...',
  update_cf_invalid_name => 'Удаление настраиваемого поля «##field##» с недопустимым именем...',
  update_flags_bad_name => 'Недопустимое имя вида согласования: «##flag##». Переименуйте его, убрав пробелы и запятые.
',
  update_nomail_bad => 'ПРЕДУПРЕЖДЕНИЕ: в ##data##/nomail перечислены пользователи без учётных записей в этой системе. Несопоставленные записи перенесены в ##data##/nomail.bad:
',
  update_queries_to_tags => 'Заполнение новой таблицы «tag»:',
  update_quips => 'Теперь реплики хранятся в базе данных. Содержимое ##data##/comments перенесено в базу, а файл переименован в ##data##/comments.bak. Убедившись в успешном переносе всех реплик, вы можете удалить переименованный файл.
',
  update_summary_truncate_comment => 'При обновлении краткое описание было сокращено до 255 символов. Исходный текст:

##summary##',
  update_summary_truncated => 'ПРЕДУПРЕЖДЕНИЕ: в некоторых задачах краткое описание превышало 255 символов. Полные исходные описания скопированы в комментарии, а сами описания сокращены до 255 символов. Номера затронутых задач:
',
  webdot_bad_htaccess => 'ПРЕДУПРЕЖДЕНИЕ: изображения графа зависимостей недоступны. Удалите ##dir##/.htaccess и снова запустите checksetup.pl.
',
);

1;
