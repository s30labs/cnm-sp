#!/usr/bin/perl -w
#------------------------------------------------------------------------------
# Test of _check/wmi-check (cnm-sp), with CNMScripts::WMIc simulated: no Windows, no network.
# The plain check (OSType) and phase 1 of the assistant (-l, the file of candidates that
# ProvisionLite writes; cnm-docs, PROY-CNM-Metricas-Nuevas-Plan 4.5).
#
#   perl /opt/cnm-sp/_tests/wmi-check.t
#------------------------------------------------------------------------------
use strict;
use Test::More;
use File::Temp qw(tempdir);
use FindBin;

my $CHECK = "$FindBin::Bin/../_check/wmi-check";
my $T = tempdir(CLEANUP=>1);
mkdir("$T/CNMScripts");
# The simulated module: STUB_OK (1 answers, 0 does not), STUB_ROWS (the services that the equipment
# has, separated by commas, as Windows writes them), STUB_DIR (its working_dir)
open(my $h, '>', "$T/CNMScripts/WMIc.pm") or die;
print $h <<'PM';
package CNMScripts::WMIc;
sub new { my ($c,%a)=@_; return bless { %a, en=>0 }, $c; }
sub check_tcp_port { return ($ENV{STUB_PORT} // 1, 0); }
sub working_dir { return $ENV{STUB_DIR}; }
sub err_num { return $_[0]{en}; } sub err_str { return $_[0]{en} ? 'rpc_s_access_denied' : ''; }
sub get_wmi_counters { my ($s,$f,$iid)=@_;
	if (! $ENV{STUB_OK}) { $s->{en}=2; return $iid ? {} : []; }
	if ($iid) { return { map { $_ => { 'Name'=>$_, 'State'=>'Running' } } grep { $_ ne '' } split(/,/, $ENV{STUB_ROWS} // '') }; }
	return [ { 'OSType'=>'18' } ]; }
1;
PM
close($h);

sub run {
my ($env,@args)=@_;
	local %ENV = (%ENV, STUB_DIR=>$T, STUB_OK=>1, %$env);
	my $cmd = "perl -e 'BEGIN { require \"$T/CNMScripts/WMIc.pm\"; \$INC{\"CNMScripts/WMIc.pm\"}=1; } \@ARGV=\@ARGV; do \"$CHECK\"; die \$@ if \$@;' -- ".join(' ', map { "'$_'" } @args)." 2>$T/err";
	my $out = `$cmd`;
	my $err = do { local $/; open(my $e,'<',"$T/err"); <$e> };
	return ($out, $err);
}
my $NC=0;
sub cands { $NC++; my $f="$T/c$NC.txt"; open(my $h,'>',$f) or die; print $h @_; close($h); return $f; }
sub query { my $f="$T/$_[0]"; open(my $h,'<',$f) or return ''; local $/; my $q=<$h>; close($h); return $q; }

#--- The plain check, as always
my ($o,$e) = run({}, '-n','192.0.2.1','-u','u','-p','p');
is($o, "1\n", 'sin -l: 1 si responde OSType'); is($e, '', 'nada por stderr');
is(query('wmi-check_Win32_OperatingSystem.wsql'), "SELECT OSType FROM Win32_OperatingSystem\n", 'sin -l: la consulta de siempre');
($o) = run({ STUB_OK=>0 }, '-n','192.0.2.1','-u','u','-p','p');
is($o, "0\n", 'sin -l: 0 si no responde');
($o) = run({}, '-n','192.0.2.1','-u','u');
is($o, "0\n", 'sin clave: 0');

#--- Phase 1: the services of the candidates
my $cf = cands("custom_562367a7\t-i=Name\t-f=MSSQLSERVER\n", "custom_aaaa0001\t-i=Name\t-f=Spooler\n", "xagt_004511\t-f=SNMP\n",
					"custom_dddd0004\t-i=Name\t-f=mssqlserver\n", "custom_eeee0005\t-i=DisplayName\t-f=Otro\n", "custom_ffff0006\t-i=Name\n",
					"custom_gggg0007\t-i=Name\t-f=O'Brien\n", "no es una linea\n");
($o,$e) = run({ STUB_ROWS=>'MSSQLSERVER,SNMP,W32Time' }, '-n','192.0.2.1','-u','u','-p','p','-l',$cf);
is($o, "1\ncustom_562367a7\ncustom_dddd0004\nxagt_004511\n", '-l: la puerta y los subtipos cuyo servicio esta en el equipo, sin distinguir mayusculas');
is($e, '', '-l: nada por stderr');
is(query('wmi-check_Win32_Service.wsql'), "SELECT Name,State FROM Win32_Service WHERE Name='MSSQLSERVER' OR Name='SNMP' OR Name='Spooler'\n",
	'-l: una consulta, cada servicio una vez (como lo escribe la primera candidata), sin los de otro -i, sin -f ni con comilla');
($o) = run({ STUB_ROWS=>'' }, '-n','192.0.2.1','-u','u','-p','p','-l',$cf);
is($o, "1\n", '-l: responde pero no tiene ninguno: 1 y nada mas');
($o) = run({ STUB_OK=>0, STUB_ROWS=>'MSSQLSERVER' }, '-n','192.0.2.1','-u','u','-p','p','-l',$cf);
is($o, "0\n", '-l: sin respuesta a la consulta: 0 y ninguna');
($o) = run({ STUB_PORT=>0, STUB_ROWS=>'MSSQLSERVER' }, '-n','192.0.2.1','-u','u','-p','p','-l',$cf);
is($o, "0\n", '-l: sin el puerto 135: 0 y ninguna');
($o) = run({ STUB_ROWS=>'MSSQLSERVER' }, '-n','192.0.2.1','-u','u','-p','p','-l',cands("custom_eeee0005\t-i=DisplayName\t-f=Otro\n"));
is($o, "1\n", '-l sin ningun servicio que preguntar: la comprobacion de siempre (OSType)');
($o,$e) = run({ STUB_ROWS=>'MSSQLSERVER' }, '-n','192.0.2.1','-u','u','-p','p','-l',"$T/no-existe");
is_deeply([ $o, $e ], [ "1\n", '' ], '-l con un fichero que no existe: la de siempre, sin error');
($o) = run({ STUB_ROWS=>'MSSQLSERVER' }, '-n','192.0.2.1','-u','u','-p','p','-l',$cf,'-v');
like($o, qr/^1\ncustom_562367a7\n.*\n3 servicios preguntados, 1 en el equipo\n/s, '-v: despues de los subtipos, lo que ha pasado');

done_testing();
