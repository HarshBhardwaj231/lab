<?php
// Applies students.xsl to students.xml on the server (XSLT)
$xml = new DOMDocument();
$xml->load(__DIR__ . '/students.xml');
$xsl = new DOMDocument();
$xsl->load(__DIR__ . '/students.xsl');
$proc = new XSLTProcessor();
$proc->importStylesheet($xsl);
echo $proc->transformToXML($xml);
