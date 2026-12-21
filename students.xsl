<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
<html><head><style>
body{font-family:Arial;padding:20px}
table{border-collapse:collapse}
th,td{border:1px solid #444;padding:8px 12px}
th{background:#ddd}
</style></head><body>
<h2>Student Data (XML + XSLT)</h2>
<table>
<tr><th>Roll</th><th>Name</th><th>Course</th><th>Marks</th></tr>
<xsl:for-each select="students/student">
<tr><td><xsl:value-of select="roll"/></td><td><xsl:value-of select="name"/></td>
<td><xsl:value-of select="course"/></td><td><xsl:value-of select="marks"/></td></tr>
</xsl:for-each>
</table></body></html>
</xsl:template>
</xsl:stylesheet>
