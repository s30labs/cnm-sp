#!/usr/bin/perl -w
BEGIN { $main::MYHEADER = <<MYHEADER;
#--------------------------------------------------------------------
# <CNMDOCU>
# NAME:  linux_metric_db_mysqlCmd.pl
# AUTHOR: Fernando Marin <fmarin\@s30labs.com>
# DATE: 27/01/2015
# VERSION: 1.1
#
# DESCRIPTION:
# Obtiene una metrica a partir de una consulta SQL a un servidor MySQL o MariaDB (cliente mysql).
# Cada columna del resultado es una metrica: su nombre es la etiqueta (-label) y su valor, el dato.
#
# USAGE:
# linux_metric_db_mysqlCmd.pl -host 1.1.1.1 -db MYDATABASE -user user1 -pwd mysecret -sqlcmd "SELECT COUNT(*) AS Usuarios FROM users" [-port 3306] [-tag 001] [-label Usuarios]
# linux_metric_db_mysqlCmd.pl -h  : Help
#
# -host       : Database Server Host
# -port       : Port (default 3306)
# -db         : Database
# -user       : DB User
# -pwd	     : DB User Password
# -sqlcmd     : SQL Sentence
# -tag        : Tag associated with the metric (several, separated by ,)
# -label      : Label associated with the metric (several, separated by ,)
# -cols       : Columns of the query. Separated by ;
# -v/-verbose : Verbose output (debug)
# -h/-help    : Help
#
# </CNMDOCU>
#--------------------------------------------------------------------
MYHEADER
};
use lib '/opt/crawler/bin/';
use strict;
use warnings;
use Getopt::Long;
use CNMScripts::MySQL;
use JSON;
use Data::Dumper;

#--------------------------------------------------------------------
my $TIMEOUT=30;

#--------------------------------------------------------------------
my $script = CNMScripts::MySQL->new('timeout'=>$TIMEOUT);
my %opts = ();
my $ok=GetOptions (\%opts,  'h','help','v','verbose','user=s','pwd=s','port=s','host=s', 'db=s', 'sqlcmd=s', 'tag=s', 'label=s', 'cols=s');
if (! $ok) {
	print STDERR "***ERROR EN EL PASO DE PARAMETROS***\n";	
	$script->usage($main::MYHEADER); 
	exit 1;
}

#my $LIST_METRICS=0;
#if (defined $opts{'l'}) {
#	$LIST_METRICS=1;
#	foreach my $tag (sort keys %CMDS) {
#		&{$PARSERS{$tag}}($script, '', '');
#	}		
#	exit 0;
#}

my $VERBOSE = ((defined $opts{'v'}) || (defined $opts{'verbose'})) ? 1 : 0;

if ( ($opts{'h'}) || ($opts{'help'})) { $script->usage($main::MYHEADER); }

my $ip = ($opts{'host'}) ? $opts{'host'} : $script->usage($main::MYHEADER);
$script->host($ip);

my $sqlcmd = ($opts{'sqlcmd'}) ? $opts{'sqlcmd'} : $script->usage($main::MYHEADER);
$script->sqlcmd($sqlcmd);

my $port = ((defined $opts{'port'}) && ($opts{'port'})=~/\d+/) ? $opts{'port'} : 3306;
$script->port($port);

my $user = (defined $opts{'user'}) ? $opts{'user'} : '';
$script->user($user);
my $pwd = (defined $opts{'pwd'}) ? $opts{'pwd'} : '';
$script->pwd($pwd);
my $db = (defined $opts{'db'}) ? $opts{'db'} : '';
$script->db($db);

my @fields=(defined $opts{'cols'}) ? split(';',$opts{'cols'}) : [];
my $json = (defined $opts{'cols'}) ? 0 : 1;
 
if ($VERBOSE) { 
	# The password is never written, not even in verbose mode
	my %shown = %opts;
	$shown{'pwd'} = '***' if (defined $shown{'pwd'});
	print "PARAMETERS *****\n";
	print Dumper (\%shown);
	print "ip=$ip port=$port user=$user pwd=*** sqlcmd=$sqlcmd json=$json\n"; 
	print "*****\n";
}

#--------------------------------------------------------------------
#my $data = $script->sqlcmd_run($sqlcmd, {'json'=>1});
my $data = $script->sqlcmd_run($sqlcmd, {'json'=>$json, 'fields'=>\@fields});

my $tag = (defined $opts{'tag'}) ? $opts{'tag'} : '001';
my $label = (defined $opts{'label'}) ? $opts{'label'} : 'Metrica1';

my @tags = ( '001', '002' );
if (defined $opts{'tag'}) { @tags = split (',', $opts{'tag'}); }
my @labels = ( 'Metrica1', 'RC' );
if (defined $opts{'label'}) { @labels = split (',', $opts{'label'}); }
my $i=0;
my %label2tag=();
my %tag2label=();
for ($i..scalar(@tags)-1) { 
	$label2tag{$labels[$i]} = $tags[$i];
	$tag2label{$tags[$i]} = $labels[$i];
	$i++;
}

if ($script->err_num() != 0) {
   print STDERR $script->err_str()."\n";
}

if ($VERBOSE) {
   print Dumper($data);
	print Dumper(\%label2tag);
}

#$i=0;
#foreach my $kv (@$data) { 
#
#	if ($kv->{'label'}) { 
#		my $label = $kv->{'label'};
#		my $tag = $label2tag{$label};
#		$script->test_init($tag,$label);
#		$script->test_done($tag,$kv->{'value'});
#	}
#	$i++;
#}


foreach my $tag (sort @tags) {

	my $label = $tag2label{$tag};
	my $value = 'U';
	foreach my $kv (@$data) {
		if ((exists $kv->{'label'}) && ($kv->{'label'} eq $label)) {
			$value = $kv->{'value'};
			last;
		}
	}
	$script->test_init($tag,$label);
	$script->test_done($tag,$value);
}

#my $error_tag='002';
#my $error_label='Return Code';
#my $error = $script->err_num();
##$script->test_init($error_tag,$error_label);
#$script->test_done($error_tag,$error);

$script->print_metric_data();

exit 0;


