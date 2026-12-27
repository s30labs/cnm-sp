<?php
// Generado por cnm-control plugin build: no editar; se cambia el descriptor (.json)
$TIPS[]=array(
	'id_ref' => 'qnap_disk_status',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Estado del disco (QTS-MIB::diskStatus); cada instancia es un disco, con su numero (diskID) como etiqueta. Good es el estado normal; cualquier otro texto cuenta como Otro estado.',
);
$TIPS[]=array(
	'id_ref' => 'qnap_disk_temp',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Temperatura de cada disco en grados centigrados (QTS-MIB::diskTemperature).',
);
$TIPS[]=array(
	'id_ref' => 'qnap_raid_status',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Estado de cada RAID (QTS-MIB::raidStatus). Ready es el estado normal; cualquier otro texto cuenta como Otro estado.',
);
$TIPS[]=array(
	'id_ref' => 'qnap_pool_usage',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Porcentaje ocupado de cada pool: 100*(capacidad-libre)/capacidad (QTS-MIB::storagepoolCapacity y storagepoolFreeSize).',
);
$TIPS[]=array(
	'id_ref' => 'qnap_pool_status',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Estado de cada pool (QTS-MIB::storagepoolStatus).',
);
$TIPS[]=array(
	'id_ref' => 'qnap_temperature',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Temperatura de la CPU y del sistema en grados centigrados (QTS-MIB::cpuTemperature y systemTemperature).',
);
$TIPS[]=array(
	'id_ref' => 'qnap_fan_speed',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Velocidad de cada ventilador en rpm (QTS-MIB::sysFanSpeed).',
);
$TIPS[]=array(
	'id_ref' => 'qnaph_disk_status',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Estado del disco (QUTSHERO-MIB::diskStatus); cada instancia es un disco, con su numero (diskID) como etiqueta. Good es el estado normal; cualquier otro texto cuenta como Otro estado.',
);
$TIPS[]=array(
	'id_ref' => 'qnaph_disk_temp',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Temperatura de cada disco en grados centigrados (QUTSHERO-MIB::diskTemperature).',
);
$TIPS[]=array(
	'id_ref' => 'qnaph_raid_status',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Estado de cada RAID (QUTSHERO-MIB::raidStatus). Ready es el estado normal; cualquier otro texto cuenta como Otro estado.',
);
$TIPS[]=array(
	'id_ref' => 'qnaph_pool_usage',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Porcentaje ocupado de cada pool: 100*(capacidad-libre)/capacidad (QUTSHERO-MIB::storagepoolCapacity y storagepoolFreeSize).',
);
$TIPS[]=array(
	'id_ref' => 'qnaph_pool_status',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Estado de cada pool (QUTSHERO-MIB::storagepoolStatus).',
);
$TIPS[]=array(
	'id_ref' => 'qnaph_temperature',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Temperatura de la CPU y del sistema en grados centigrados (QUTSHERO-MIB::cpuTemperature y systemTemperature).',
);
$TIPS[]=array(
	'id_ref' => 'qnaph_fan_speed',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Velocidad de cada ventilador en rpm (QUTSHERO-MIB::sysFanSpeed).',
);
$TIPS[]=array(
	'id_ref' => 'qnap_power_status',
	'tip_type' => 'cfg',
	'url' => '',
	'date' => '',
	'tip_class' => '1',
	'name' => 'Descripcion',
	'descr' => 'Estado de cada fila de la tabla de fuentes de QNAP (NAS-MIB::QnapPowerStatus). La tabla incluye tambien los recintos BOOT y USB, que no son fuentes y valen siempre ok. Cada fila se nombra por QnapPowerIndex: QnapPowerID se repite entre recintos.',
);
?>
