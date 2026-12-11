<?xml version="1.0" encoding="UTF-8"?>

<!--**********************************************************
Copyright 2019  All Rights Reserved
Robert A. Beezer, David W. Farmer, Alex Jordan
***********************************************************-->

<!-- Catalog page: books and other projects authored with PreTeXt,  -->
<!-- grouped by subject and level, then the projects being          -->
<!-- converted and those in development.  Each entry is displayed   -->
<!-- as on the Gallery page, whose stylesheet is imported; the      -->
<!-- sections, filters and counts are templates there as well.      -->
<!-- Build it like the Gallery page: xsltproc with its xinclude     -->
<!-- option, this stylesheet, and src/projects.xml.                 -->

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0"
                xmlns:exsl="http://exslt.org/common"
                extension-element-prefixes="exsl"
>

<xsl:import href="gallery-catalog-html.xsl"/>

<xsl:template match="register">
    <html>
        <head>
            <title>Catalog of PreTeXt Projects</title>
            <meta name="save_as" content="catalog.html" />
            <meta name="url" content="" />
            <meta name="slug" content="catalog" />
        </head>
        <body>
            <h3 id="catalog">Catalog</h3>
            <p>Books and other projects authored with PreTeXt, grouped by subject and level.  Projects being converted to PreTeXt, and projects still in development, come at the end, in sections of their own.  Each title links to the project's own pages.</p>
            <p>The <a href="gallery.html">Gallery</a> shows ten exemplary textbooks.  Course notes, lab manuals and other materials written for particular courses are in <a href="materials.html">Course Materials</a>.</p>

            <xsl:apply-templates select="." mode="filters"/>

            <div class="catalog">
                <div class="projects">
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Mathematics, Primary'"/>
                        <xsl:with-param name="subject" select="'math'"/>
                        <xsl:with-param name="level"   select="'primary'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Mathematics, Secondary'"/>
                        <xsl:with-param name="subject" select="'math'"/>
                        <xsl:with-param name="level"   select="'secondary'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Mathematics, Lower Division'"/>
                        <xsl:with-param name="subject" select="'math'"/>
                        <xsl:with-param name="level"   select="'ugld'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Mathematics, Upper Division'"/>
                        <xsl:with-param name="subject" select="'math'"/>
                        <xsl:with-param name="level"   select="'ugud'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Mathematics, Graduate'"/>
                        <xsl:with-param name="subject" select="'math'"/>
                        <xsl:with-param name="level"   select="'grad'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Statistics'"/>
                        <xsl:with-param name="subject" select="'statistics'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Computer Science'"/>
                        <xsl:with-param name="subject" select="'cs'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Engineering'"/>
                        <xsl:with-param name="subject" select="'engr'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Physics'"/>
                        <xsl:with-param name="subject" select="'physics'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Chemistry'"/>
                        <xsl:with-param name="subject" select="'chemistry'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Biology'"/>
                        <xsl:with-param name="subject" select="'biology'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Earth and Atmospheric Science'"/>
                        <xsl:with-param name="subject" select="'earth'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Science'"/>
                        <xsl:with-param name="subject" select="'science'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Expository'"/>
                        <xsl:with-param name="subject" select="'expository'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Documentation'"/>
                        <xsl:with-param name="subject" select="'doc'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Miscellaneous'"/>
                        <xsl:with-param name="subject" select="'misc'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Music'"/>
                        <xsl:with-param name="subject" select="'music'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Writing'"/>
                        <xsl:with-param name="subject" select="'writing'"/>
                    </xsl:apply-templates>
                    <xsl:apply-templates select="." mode="subject-level">
                        <xsl:with-param name="heading" select="'Languages'"/>
                        <xsl:with-param name="subject" select="'language'"/>
                    </xsl:apply-templates>
                    <!-- Anything no section above takes, so no entry can vanish -->
                    <xsl:apply-templates select="." mode="unplaced"/>
                    <!-- All texts being converted, lumped together -->
                     <xsl:apply-templates select="." mode="phase">
                        <xsl:with-param name="heading" select="'Mature, Converting to PreTeXt'"/>
                        <xsl:with-param name="phase" select="'converting'"/>
                    </xsl:apply-templates>
                    <!-- All texts under development, lumped together -->
                     <xsl:apply-templates select="." mode="phase">
                        <xsl:with-param name="heading" select="'In Development'"/>
                        <xsl:with-param name="phase" select="'develop'"/>
                    </xsl:apply-templates>
                 </div>
                <xsl:apply-templates select="." mode="summary-stats"/>
            </div>

            <xsl:call-template name="filter-script"/>
        </body>
    </html>
</xsl:template>

</xsl:stylesheet>
