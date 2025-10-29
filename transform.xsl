<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

    <!-- Определяем ключ для курсов, которые читает определенный преподаватель -->
    <xsl:key name="courses-by-teacher" match="course" use="teacher"/>

    <!-- Определяем ключ для курсов, которые рассматривают тему XML -->
    <xsl:key name="courses-by-topic" match="course" use="topics/topic"/>

    <xsl:output method="html" indent="yes"/>

    <xsl:template match="/">
        <html>
            <body>
                <h1>Наши курсы</h1>

                <!-- Курсы, которые читает Борисов И.О. -->
                <h3>Курсы, которые читает Борисов И.О.</h3>
                <ul>
                    <xsl:for-each select="courses/course[key('courses-by-teacher', 'Борисов И.О.')]/name">
                        <li><xsl:value-of select="."/></li>
                    </xsl:for-each>
                </ul>

                <!-- Курсы, которые используют тему XML -->
                <h3>Курсы, которые используют XML</h3>
                <ul>
                    <xsl:for-each select="courses/course[key('courses-by-topic', 'XML')]/name">
                        <li><xsl:value-of select="."/></li>
                    </xsl:for-each>
                </ul>

                <!-- Курсы, которые читает Борисов И.О. и используют XSLT -->
                <h3>Курсы, которые читает Борисов И.О. и используют XSLT</h3>
                <ul>
                    <xsl:for-each select="courses/course[key('courses-by-teacher', 'Борисов И.О.') and key('courses-by-topic', 'XSLT')]/name">
                        <li><xsl:value-of select="."/></li>
                    </xsl:for-each>
                </ul>

            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
