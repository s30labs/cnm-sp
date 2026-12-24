<?php
      $TIPS[]=array(
         'id_ref' => 'linux_metric_db_mysqlCmd.pl',  'tip_type' => 'script', 'url' => '',
         'date' => '',     'tip_class' => 1, 'name' => 'Descripcion',
         'descr' => 'Allows SQL command execution on MySQL Server. Useful for creating custom metrics returning a numeric value.

The parameters are:

 linux_metric_db_mysqlCmd.pl -host 1.1.1.1 -db MYDATABASE -user user1 -pwd mysecret -sqlcmd "SELECT COUNT(*) AS Usuarios FROM users" [-port 3306] [-tag 001] [-label Usuarios]
 linux_metric_db_mysqlCmd.pl -h  : Help

 -host       : Database Server Host
 -port       : Port (default 3306)
 -db         : Database
 -user       : DB User
 -pwd        : DB User Password
 -sqlcmd     : SQL Sentence (each column is a metric: its name is the label)
 -tag        : Tag associated with the metric (several, separated by ,)
 -label      : Label associated with the metric (several, separated by ,)
 -cols       : Columns of the query, separated by ;
 -v/-verbose : Verbose output (debug, without the password)
 -h/-help    : Help
',
      );

?>
