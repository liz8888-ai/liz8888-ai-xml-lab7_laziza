<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:template match="/">
  <html><body>
  <h2><xsl:value-of select="class/@name"/></h2>
  <table border="1">
    <tr><th>Roll</th><th>Name</th><th>Marks</th><th>Result</th></tr>
    <xsl:for-each select="class/student">
      <xsl:sort select="marks" data-type="number" order="descending"/>
      <tr>
        <td><xsl:value-of select="@roll"/></td>
        <td><xsl:value-of select="name"/><xsl:if test="city = 'Tashkent'"> (T)</xsl:if></td>
        <td><xsl:value-of select="marks"/></td>
        <td>
          <xsl:choose>
            <xsl:when test="marks &gt;= 75">Distinction</xsl:when>
            <xsl:when test="marks &gt;= 40">Pass</xsl:when>
            <xsl:otherwise>Fail</xsl:otherwise>
          </xsl:choose>
        </td>
      </tr>
    </xsl:for-each>
  </table>
  </body></html>
</xsl:template>
</xsl:stylesheet>
