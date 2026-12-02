<?xml version="1.0" encoding="UTF-8"?>

<!--**********************************************************
Copyright 2019  All Rights Reserved
Robert A. Beezer, David W. Farmer, Alex Jordan
***********************************************************-->

<!-- Course Materials page: course notes, lab manuals and other     -->
<!-- materials written for particular courses.  Grouped by subject, -->
<!-- then by level.  Each entry is displayed exactly as on the      -->
<!-- Gallery and Catalog page, whose stylesheet is imported.        -->
<!-- Build it like the Gallery and Catalog page: xsltproc with its  -->
<!-- xinclude option, this stylesheet, and src/materials.xml.        -->

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0"
                xmlns:exsl="http://exslt.org/common"
                extension-element-prefixes="exsl"
>

<xsl:import href="gallery-catalog-html.xsl"/>

<!-- Subjects and levels, in the order the page presents them -->
<xsl:variable name="subjects-rtf">
    <subject code="math" name="Mathematics"/>
    <subject code="statistics" name="Statistics"/>
    <subject code="cs" name="Computer Science"/>
    <subject code="physics" name="Physics"/>
    <subject code="chemistry" name="Chemistry"/>
    <subject code="biology" name="Biology"/>
    <subject code="earth" name="Earth and Atmospheric Science"/>
    <subject code="science" name="Science"/>
    <subject code="engr" name="Engineering"/>
    <subject code="writing" name="Writing"/>
    <subject code="language" name="Languages"/>
    <subject code="music" name="Music"/>
    <subject code="expository" name="Expository"/>
    <subject code="doc" name="Documentation"/>
    <subject code="misc" name="Miscellaneous"/>
</xsl:variable>
<xsl:variable name="subjects" select="exsl:node-set($subjects-rtf)/subject"/>

<xsl:variable name="levels-rtf">
    <level code="primary" name="Primary"/>
    <level code="secondary" name="Secondary"/>
    <level code="ugld" name="Lower Division"/>
    <level code="ugud" name="Upper Division"/>
    <level code="grad" name="Graduate"/>
    <level code="research" name="Research"/>
</xsl:variable>
<xsl:variable name="levels" select="exsl:node-set($levels-rtf)/level"/>

<xsl:template match="register">
    <xsl:variable name="register" select="."/>
    <html>
        <head>
            <title>Course Materials Authored with PreTeXt</title>
            <meta name="save_as" content="materials.html" />
            <meta name="url" content="" />
            <meta name="slug" content="materials" />
        </head>
        <body>
            <h3 id="materials">Course Materials</h3>
            <p>Course notes, lab manuals and other materials written for particular courses, authored with PreTeXt.  Textbooks are in the <a href="gallery.html">Gallery and Catalog</a>.</p>

            <div class="catalog">
                <div class="projects">
                    <xsl:for-each select="$subjects">
                        <xsl:variable name="subject" select="@code"/>
                        <xsl:variable name="subject-name" select="@name"/>
                        <xsl:for-each select="$levels">
                            <xsl:variable name="level" select="@code"/>
                            <xsl:variable name="these" select="$register/project[character/@subject = $subject and character/@level = $level]"/>
                            <xsl:if test="$these">
                                <div class="category">
                                    <span class="title">
                                        <xsl:value-of select="concat($subject-name, ', ', @name)"/>
                                    </span>
                                    <xsl:for-each select="$these">
                                        <xsl:sort select="title"/>
                                        <xsl:apply-templates select="."/>
                                    </xsl:for-each>
                                </div>
                            </xsl:if>
                        </xsl:for-each>
                    </xsl:for-each>
                    <!-- anything whose subject or level is not listed above -->
                    <xsl:variable name="other" select="project[not(character/@subject = $subjects/@code) or not(character/@level = $levels/@code)]"/>
                    <xsl:if test="$other">
                        <div class="category">
                            <span class="title">Other</span>
                            <xsl:for-each select="$other">
                                <xsl:sort select="title"/>
                                <xsl:apply-templates select="."/>
                            </xsl:for-each>
                        </div>
                    </xsl:if>
                </div>
            </div>
            <p>
                <xsl:text>Entries on this page: </xsl:text>
                <xsl:value-of select="count(project)"/>
            </p>
        </body>
    </html>
</xsl:template>

</xsl:stylesheet>
