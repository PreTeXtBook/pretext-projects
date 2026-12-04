<?xml version='1.0'?>
<!--**********************************************************
Copyright 2019  All Rights Reserved
Robert A. Beezer, David W. Farmer, Alex Jordan

This file is used by the PreTeXt project to track projects
authored and distributed with PreTeXt.  By contributing edits,
or new project files, you agree to transfer your copyright
interest to the individuals named above.
***********************************************************-->

<!-- Produce a single page with Gallery and Catalog sections.      -->
<!-- Output is an HTML file with Pelican metadata in the head,     -->
<!-- so Pelican's HTMLReader wraps it with the site theme template. -->

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0"
                xmlns:exsl="http://exslt.org/common"
                extension-element-prefixes="exsl"
>

<!-- ######################## -->
<!-- Subjects, Levels, Languages -->
<!-- ######################## -->

<!-- Subjects and levels, in the order the Course Materials page     -->
<!-- presents them and the filter menus of both pages list them.     -->
<!-- (The Catalog's sections below are written out in their own      -->
<!-- order.)  A new subject or level is added here as well.          -->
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

<!-- Projects by language: the first part of xml:lang ("fr" for both -->
<!-- "fr-FR" and "fr-CA"); a project with no xml:lang is in English  -->
<xsl:key name="lang-code" match="project[@xml:lang]"
         use="substring-before(concat(@xml:lang, '-'), '-')"/>

<!-- ######################## -->
<!-- Gallery Exemplar Entries -->
<!-- ######################## -->

<!-- This variable holds extra information for each gallery entry. -->
<!-- But with a pointer back to the project entry, we can mine all that. -->
<xsl:variable name="gallery-rtf">
    <!--  -->
    <exemplar ref="FRY-CLP1" best-url="landing" poster="http://www.math.ubc.ca/~CLP/images/clp1-cover.svg">
        <onesentence>First of four volumes of traditional calculus from the University of British Columbia.</onesentence>
     </exemplar>

    <exemplar ref="levin-DMOI" best-url="landing" poster="http://discrete.openmathbooks.org/assets/images/cover.png">
        <onesentence>An example of applying style to content.</onesentence>
    </exemplar>
    <!--  -->
    <exemplar ref="austin-ula" best-url="html" poster="https://understandinglinearalgebra.org/ula-cover.png">
        <onesentence>Applied linear algebra with custom interactive explorations.</onesentence>
    </exemplar>

   <exemplar ref="boelkins-ACS" best-url="landing" poster="https://activecalculus.org/wp-content/uploads/2025/12/ACS2E-cover.png">
        <onesentence>Calculus through active learning.</onesentence>
    </exemplar>
    <!--  -->
   <exemplar ref="yoshiwara-mfg" best-url="landing" poster="https://yoshiwarabooks.org/mfg/external/images/cover.png">
        <onesentence>Comprehensive treatment of college algebra organized around modeling, functions, and graphs.</onesentence>
    </exemplar>
    <!--  -->
   <exemplar ref="pcc-ORCCA" best-url="landing" poster="https://spot.pcc.edu/math/orcca/ed2/html/images/ORCCAbrandlogo.png">
        <onesentence>7,000 exercises, with 5,600 implemented in WeBWorK.</onesentence>
    </exemplar>
    <!--  -->
   <exemplar ref="judson-AATA" best-url="landing" poster="https://judsonbooks.org/aata-files/aata-html/external/cover/cover_aata_2022.png">
        <onesentence>Traditional abstract algebra with a heavy dose of modern Sage computational cells.</onesentence>
    </exemplar>
    <!-- Keep "Story of 8" in location 8 ;-) -->
   <exemplar ref="hitchman-eight" best-url="html" poster="https://mphitchman.com/images/surface8.svg">
        <onesentence>Expository writing, with tongue in cheek.</onesentence>
    </exemplar>
    <!--  -->
   <exemplar ref="hutchinson-mt21c" best-url="html" poster="http://musictheory.pugetsound.edu/mt21c/images/unit6/enh-mod-waltz-of-flowers-all.svg">
        <onesentence>PreTeXt is not just for STEM.</onesentence>
    </exemplar>
    <!--  -->
   <exemplar ref="bogart-CTGD" best-url="landing" poster="https://bogart.openmathbooks.org/assets/images/cover.png">
        <onesentence>Lost, found, converted, edited, and modernized.</onesentence>
    </exemplar>
    <!--  -->
</xsl:variable>

<!-- And converted to a node set of "exemplar" -->
<xsl:variable name="gallery" select="exsl:node-set($gallery-rtf)/exemplar" />


<!-- ############### -->
<!-- Entry Template  -->
<!-- ############### -->

<xsl:template match="/">
    <xsl:apply-templates/>
</xsl:template>

<!-- Main construction: combined Gallery and Catalog page        -->
<!-- Pelican's HTMLReader extracts the body content and wraps it  -->
<!-- with the site theme template (header, nav, footer, CSS/JS). -->
<!-- The site's base template already loads jQuery, knowl.js,    -->
<!-- and catalog.css, so we do not include them here.            -->
<xsl:template match="register">
    <!-- we need the register context for gallery project look-ups -->
    <xsl:variable name="register" select="."/>
    <html>
        <head>
            <title>Gallery and Catalog of PreTeXt Projects</title>
            <meta name="save_as" content="gallery.html" />
            <meta name="url" content="" />
            <meta name="slug" content="gallery" />
        </head>
        <body>

            <!-- ======= -->
            <!-- Gallery  -->
            <!-- ======= -->
            <h3>Gallery</h3>
            <p>Ten exemplary textbooks authored with PreTeXt.</p>

            <div class="gallery">
                <div class="posters">
                    <xsl:for-each select="$gallery">
                        <!-- select "register" context for project look-ups -->
                        <!-- context switch via for-each is an "exemplar"   -->
                        <xsl:apply-templates select="$register" mode="gallery-image">
                            <xsl:with-param name="exemplar" select="."/>
                        </xsl:apply-templates>
                    </xsl:for-each>
                </div>
                <div class="projects">
                    <xsl:for-each select="$gallery">
                        <xsl:apply-templates select="$register" mode="gallery-info">
                            <xsl:with-param name="exemplar" select="."/>
                        </xsl:apply-templates>
                    </xsl:for-each>
                </div>
            </div>

            <!-- ======= -->
            <!-- Catalog  -->
            <!-- ======= -->
            <h3 id="catalog">Catalog</h3>
            <p>Many books authored in PreTeXt.  Course notes, lab manuals and other materials written for particular courses are in <a href="materials.html">Course Materials</a>.</p>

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

<!-- ######################### -->
<!-- Category Sections/Filters -->
<!-- ######################### -->

<!-- Create multiple  div.category  holding multiple projects each -->

<!-- Restricted to character/@phase = 'ready' | 'mature' -->
<!-- in order to exclude 'develop' & 'converting'        -->
<xsl:template match="register" mode="subject-level">
    <xsl:param name="heading"/>
    <xsl:param name="subject"/>
    <xsl:param name="level" select="''"/>

    <xsl:variable name="these" select="project[(character/@subject = $subject) and
                                      ((character/@level = $level) or ($level = '')) and
                                      ((character/@phase = 'ready') or (character/@phase = 'mature'))
                                      ]"/>
    <!-- a section with no projects is left out -->
    <xsl:if test="$these">
        <div class="category">
            <span class="title">
                <xsl:value-of select="$heading"/>
            </span>
            <xsl:for-each select="$these">
                <xsl:sort select="title"/>
                <xsl:apply-templates select="."/>
            </xsl:for-each>
        </div>
    </xsl:if>
</xsl:template>

<!-- Projects that no section takes: a phase other than develop or   -->
<!-- converting, and no section for their subject and level.  This    -->
<!-- list must match the sections in the main template.               -->
<xsl:template match="register" mode="unplaced">
    <xsl:variable name="unplaced" select="project[
        not(character/@phase = 'develop' or character/@phase = 'converting')
        and not((character/@phase = 'ready' or character/@phase = 'mature')
                and ((character/@subject = 'math'
                      and (character/@level = 'primary' or character/@level = 'secondary'
                           or character/@level = 'ugld' or character/@level = 'ugud'
                           or character/@level = 'grad'))
                     or character/@subject = 'statistics' or character/@subject = 'cs' or character/@subject = 'engr'
                     or character/@subject = 'physics' or character/@subject = 'chemistry' or character/@subject = 'biology' or character/@subject = 'earth' or character/@subject = 'science'
                     or character/@subject = 'expository' or character/@subject = 'doc'
                     or character/@subject = 'misc' or character/@subject = 'music'
                     or character/@subject = 'writing' or character/@subject = 'language'))]"/>
    <xsl:if test="$unplaced">
        <div class="category">
            <span class="title">Other</span>
            <xsl:for-each select="$unplaced">
                <xsl:sort select="title"/>
                <xsl:apply-templates select="."/>
            </xsl:for-each>
        </div>
    </xsl:if>
</xsl:template>

<!-- *Everything* with character/@phase = $phase -->
<!-- Meant for 'develop' and 'converting'        -->
<!-- So no $subject or $level parameters         -->
<xsl:template match="register" mode="phase">
    <xsl:param name="heading"/>
    <xsl:param name="phase"/>

    <!-- a section with no projects is left out -->
    <xsl:if test="project[character/@phase = $phase]">
        <div class="category">
            <span class="title">
                <xsl:value-of select="$heading"/>
            </span>
            <xsl:for-each select="project[character/@phase = $phase]">
                <xsl:sort select="title"/>
                <xsl:apply-templates select="."/>
            </xsl:for-each>
        </div>
    </xsl:if>
</xsl:template>


<!-- ############ -->
<!-- Filter Menus -->
<!-- ############ -->

<!-- Three menus above the list: subject, level, language.  Each     -->
<!-- offers "All" and then only the values that occur on the page,   -->
<!-- with how many entries have each.  The form is hidden until the  -->
<!-- script below shows it, so without JavaScript the page lists     -->
<!-- everything, as it always has.  Each project's div carries its   -->
<!-- values as data-subject, data-level and data-lang; an entry that -->
<!-- gives more than one level, separated by commas, matches each.  -->
<xsl:template match="register" mode="filters">
    <xsl:variable name="register" select="."/>
    <form class="catalog-filters" hidden="hidden" aria-label="Filter the list">
        <label>
            <xsl:text>Subject </xsl:text>
            <select name="subject">
                <option value="">All subjects</option>
                <xsl:for-each select="$subjects">
                    <xsl:variable name="n" select="count($register/project[character/@subject = current()/@code])"/>
                    <xsl:if test="$n > 0">
                        <option value="{@code}">
                            <xsl:value-of select="concat(@name, ' (', $n, ')')"/>
                        </option>
                    </xsl:if>
                </xsl:for-each>
            </select>
        </label>
        <label>
            <xsl:text>Level </xsl:text>
            <select name="level">
                <option value="">All levels</option>
                <xsl:for-each select="$levels">
                    <!-- an entry may give more than one level: "ugud,grad,research" -->
                    <xsl:variable name="n" select="count($register/project[contains(concat(',', translate(character/@level, ' ', ','), ','), concat(',', current()/@code, ','))])"/>
                    <xsl:if test="$n > 0">
                        <option value="{@code}">
                            <xsl:value-of select="concat(@name, ' (', $n, ')')"/>
                        </option>
                    </xsl:if>
                </xsl:for-each>
            </select>
        </label>
        <label>
            <xsl:text>Language </xsl:text>
            <select name="lang">
                <option value="">All languages</option>
                <xsl:variable name="english" select="count(project[not(@xml:lang) or starts-with(@xml:lang, 'en')])"/>
                <xsl:if test="$english > 0">
                    <option value="en">
                        <xsl:value-of select="concat('English (', $english, ')')"/>
                    </option>
                </xsl:if>
                <!-- one project per language (the first in the key), -->
                <!-- then the languages sorted by their English names  -->
                <xsl:variable name="languages-rtf">
                    <xsl:for-each select="project[@xml:lang and not(starts-with(@xml:lang, 'en'))]
                                                 [generate-id() = generate-id(key('lang-code', substring-before(concat(@xml:lang, '-'), '-'))[1])]">
                        <xsl:variable name="code" select="substring-before(concat(@xml:lang, '-'), '-')"/>
                        <language code="{$code}" count="{count(key('lang-code', $code))}">
                            <xsl:attribute name="name">
                                <xsl:apply-templates select="." mode="language-name"/>
                            </xsl:attribute>
                        </language>
                    </xsl:for-each>
                </xsl:variable>
                <xsl:for-each select="exsl:node-set($languages-rtf)/language">
                    <xsl:sort select="@name"/>
                    <option value="{@code}">
                        <xsl:value-of select="concat(@name, ' (', @count, ')')"/>
                    </option>
                </xsl:for-each>
            </select>
        </label>
        <button type="button" class="catalog-filters-clear">Show all</button>
    </form>
    <p class="catalog-filters-count" aria-live="polite" hidden="hidden"/>
</xsl:template>

<!-- The styles and script for the menus, placed after the list.     -->
<!-- On each change the script hides every entry that does not match -->
<!-- all three menus, then every section (div.category, heading      -->
<!-- included) with no entry left showing.  The choices are kept in  -->
<!-- the page's address (?subject=math&level=grad&lang=fr), so a     -->
<!-- filtered list can be linked, and are read back when the page    -->
<!-- loads.  A link inside the page to a hidden entry (a             -->
<!-- translation's link to its original) clears the menus first.     -->
<!-- The site's catalog.css shades every second entry, counting      -->
<!-- hidden ones, so the shading is redone for the entries showing,  -->
<!-- in browsers that can count only the entries showing.            -->
<!-- Plain JavaScript, no libraries.                                 -->
<xsl:template name="filter-script">
    <style>
        <xsl:text><![CDATA[
.catalog-filters { display: flex; flex-wrap: wrap; align-items: center; gap: 0.5em 1.5em; margin: 0.5em 0 1em 0; }
.catalog-filters .catalog-filters-clear { display: inline-block; margin: 0; padding: 0.1em 0.8em; border: 1px solid #888; border-radius: 3px; background: #f4f4f4; font: inherit; font-size: 90%; }
.catalog-filters-count { font-style: italic; }
.catalog-filters[hidden], .catalog-filters-count[hidden] { display: none; }
.catalog .projects .category[hidden], .catalog .projects .book-summary[hidden] { display: none; }
@supports selector(:nth-child(2n of .x)) {
  .catalog .projects .book-summary:nth-of-type(even) { background: none; }
  .catalog .projects .book-summary:nth-child(even of .book-summary:not([hidden])) { background: #efe; }
}
]]></xsl:text>
    </style>
    <script>
        <xsl:text><![CDATA[
(function () {
  var form = document.querySelector('form.catalog-filters');
  var list = document.querySelector('.catalog .projects');
  var count = document.querySelector('.catalog-filters-count');
  if (!form || !list || !count) { return; }
  var keys = ['subject', 'level', 'lang'];
  var entries = Array.prototype.slice.call(list.querySelectorAll('.book-summary'));
  var sections = Array.prototype.slice.call(list.querySelectorAll('.category'));

  function choices() {
    var c = {};
    keys.forEach(function (k) { c[k] = form.elements[k].value; });
    return c;
  }

  function apply(record) {
    var c = choices();
    var shown = 0;
    entries.forEach(function (e) {
      var ok = keys.every(function (k) {
        return !c[k] || (e.dataset[k] || '').split(/[\s,]+/).indexOf(c[k]) >= 0;
      });
      e.hidden = !ok;
      if (ok) { shown += 1; }
    });
    sections.forEach(function (s) {
      s.hidden = !s.querySelector('.book-summary:not([hidden])');
    });
    var all = keys.every(function (k) { return !c[k]; });
    count.hidden = all;
    count.textContent = shown === 0 ? 'No entries match.'
                        : 'Showing ' + shown + ' of ' + entries.length + ' entries.';
    if (record) {
      var q = new URLSearchParams(window.location.search);
      keys.forEach(function (k) { if (c[k]) { q.set(k, c[k]); } else { q.delete(k); } });
      var s = q.toString();
      window.history.replaceState(null, '', window.location.pathname + (s ? '?' + s : '') + window.location.hash);
    }
  }

  function clear() {
    keys.forEach(function (k) { form.elements[k].value = ''; });
    apply(true);
  }

  var q = new URLSearchParams(window.location.search);
  keys.forEach(function (k) {
    var v = q.get(k);
    var menu = form.elements[k];
    if (v && Array.prototype.some.call(menu.options, function (o) { return o.value === v; })) {
      menu.value = v;
    }
  });

  form.addEventListener('change', function () { apply(true); });
  form.querySelector('.catalog-filters-clear').addEventListener('click', clear);
  document.addEventListener('click', function (ev) {
    var a = ev.target.closest ? ev.target.closest('a[href^="#"]') : null;
    if (!a) { return; }
    var t = document.getElementById(decodeURIComponent(a.getAttribute('href').slice(1)));
    if (t && t.closest('[hidden]')) { clear(); }
  });

  form.hidden = false;
  apply(false);
})();
]]></xsl:text>
    </script>
</xsl:template>

<!-- ############### -->
<!-- Single Projects -->
<!-- ############### -->

<!-- Each project is a  div.book-summary -->

<xsl:template match="project">
    <!-- Create complete title.  Documentation suggests no markup, -->
    <!-- but we do our best to capture and reproduce any HTML      -->
    <xsl:variable name="project-title">
        <xsl:copy-of select="title/node()"/>
        <xsl:if test ="subtitle/node()">
            <xsl:text>: </xsl:text>
            <xsl:copy-of select="subtitle/node()"/>
        </xsl:if>
    </xsl:variable>
    <!-- Determine a good link for title, in preference -->
    <!-- @landing, @html, @pdf, @print, @source, null   -->
    <xsl:variable name="best-project-url">
        <xsl:choose>
            <xsl:when test="not(normalize-space(sites/@landing) = '')">
                <xsl:value-of select="normalize-space(sites/@landing)"/>
            </xsl:when>
            <xsl:when test="not(normalize-space(sites/@html) = '')">
                <xsl:value-of select="normalize-space(sites/@html)"/>
            </xsl:when>
            <xsl:when test="not(normalize-space(sites/@pdf) = '')">
                <xsl:value-of select="normalize-space(sites/@pdf)"/>
            </xsl:when>
            <xsl:when test="not(normalize-space(sites/@print) = '')">
                <xsl:value-of select="normalize-space(sites/@print)"/>
            </xsl:when>
            <xsl:when test="not(normalize-space(sites/@source) = '')">
                <xsl:value-of select="normalize-space(sites/@source)"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:text/>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:variable>
    <!-- project's div, with its subject, level and language for the -->
    <!-- filter menus (see the "filters" templates below)            -->
    <div class="book-summary" id="{@xml:id}"
         data-subject="{character/@subject}" data-level="{character/@level}">
        <xsl:attribute name="data-lang">
            <xsl:choose>
                <xsl:when test="@xml:lang">
                    <xsl:value-of select="substring-before(concat(@xml:lang, '-'), '-')"/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:text>en</xsl:text>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:attribute>
        <div class="biblio">
            <!-- Title as hyperlink if there is -->
            <!-- a rational URL, else plain     -->
            <xsl:choose>
                <xsl:when test="not($best-project-url = '')">
                    <a href="{$best-project-url}" class="title" target="_blank">
                        <xsl:copy-of select="$project-title"/>
                    </a>
                </xsl:when>
                <xsl:otherwise>
                    <span class="title">
                        <xsl:copy-of select="$project-title"/>
                    </span>
                </xsl:otherwise>
            </xsl:choose>
            <xsl:if test="author">
                <xsl:text>, </xsl:text>
            </xsl:if>
            <span class="authors">
                <xsl:apply-templates select="author"/>
            </span>
            <!-- a book not in English says which language it is in;  -->
            <!-- a translation names its translators, and says when    -->
            <!-- it is a machine translation or machine-assisted       -->
            <xsl:if test="@xml:lang and not(starts-with(@xml:lang, 'en'))">
                <xsl:text> </xsl:text>
                <span class="language">
                    <xsl:text>(in </xsl:text>
                    <xsl:apply-templates select="." mode="language-name"/>
                    <xsl:choose>
                        <xsl:when test="translation/@method = 'machine' or translation/@method = 'machine-assisted'">
                            <xsl:text>, </xsl:text>
                            <xsl:apply-templates select="translation" mode="kind"/>
                            <xsl:if test="translation/translator">
                                <xsl:text> by </xsl:text>
                                <xsl:apply-templates select="translation/translator"/>
                            </xsl:if>
                        </xsl:when>
                        <xsl:when test="translation/translator">
                            <xsl:choose>
                                <xsl:when test="translation/@adapted = 'yes'">
                                    <xsl:text>, translated and adapted by </xsl:text>
                                </xsl:when>
                                <xsl:otherwise>
                                    <xsl:text>, translated by </xsl:text>
                                </xsl:otherwise>
                            </xsl:choose>
                            <xsl:apply-templates select="translation/translator"/>
                        </xsl:when>
                    </xsl:choose>
                    <xsl:text>)</xsl:text>
                </span>
            </xsl:if>
        </div>
        <!-- a translation links its originals, an original its translations -->
        <xsl:apply-templates select="translation"/>
        <xsl:apply-templates select="." mode="translations"/>
        <!-- "onesentence" is required, once enforced can drop test on "description" -->
        <xsl:if test="onesentence|description">
            <div class="blurb">
                <p>
                    <xsl:copy-of select="onesentence/node()"/>
                    <!-- no optional"description",                 -->
                    <!-- then next template won't match            -->
                    <!-- "description" hidden as "Read more" knowl -->
                    <xsl:apply-templates select="description"/>
                </p>
            </div>
        </xsl:if>
        <div class="badges">
            <xsl:apply-templates select="recognition"/>
            <xsl:apply-templates select="features"/>
            <xsl:apply-templates select="license"/>
        </div>
    </div>
</xsl:template>

<!-- A translation links the entry of each work it translates, -->
<!-- named in its @of, separated by spaces                     -->
<xsl:template match="translation">
    <xsl:variable name="ids" select="concat(' ', normalize-space(@of), ' ')"/>
    <xsl:variable name="originals" select="/register/project[contains($ids, concat(' ', @xml:id, ' '))]"/>
    <xsl:if test="$originals">
        <div class="translation">
            <xsl:apply-templates select="." mode="kind">
                <xsl:with-param name="capital" select="true()"/>
            </xsl:apply-templates>
            <xsl:text> of </xsl:text>
            <xsl:for-each select="$originals">
                <xsl:sort select="title"/>
                <xsl:if test="position() > 1">
                    <xsl:choose>
                        <xsl:when test="position() = last()">
                            <xsl:text> and </xsl:text>
                        </xsl:when>
                        <xsl:otherwise>
                            <xsl:text>, </xsl:text>
                        </xsl:otherwise>
                    </xsl:choose>
                </xsl:if>
                <a href="#{@xml:id}">
                    <i>
                        <xsl:value-of select="title"/>
                        <xsl:if test="subtitle/node()">
                            <xsl:text>: </xsl:text>
                            <xsl:value-of select="subtitle"/>
                        </xsl:if>
                    </i>
                </a>
            </xsl:for-each>
            <xsl:text>.</xsl:text>
        </div>
    </xsl:if>
</xsl:template>

<!-- A work lists its translations in the catalog, by language -->
<xsl:template match="project" mode="translations">
    <xsl:variable name="id" select="concat(' ', @xml:id, ' ')"/>
    <xsl:variable name="translations" select="/register/project[contains(concat(' ', normalize-space(translation/@of), ' '), $id)]"/>
    <xsl:if test="$translations">
        <div class="translations">
            <xsl:text>Translations: </xsl:text>
            <xsl:for-each select="$translations">
                <xsl:sort select="@xml:lang"/>
                <xsl:if test="position() > 1">
                    <xsl:text>, </xsl:text>
                </xsl:if>
                <a href="#{@xml:id}">
                    <xsl:apply-templates select="." mode="language-name"/>
                </a>
                <xsl:if test="translation/@method = 'machine' or translation/@method = 'machine-assisted'">
                    <xsl:text> (</xsl:text>
                    <xsl:apply-templates select="translation" mode="kind"/>
                    <xsl:text>)</xsl:text>
                </xsl:if>
            </xsl:for-each>
            <xsl:text>.</xsl:text>
        </div>
    </xsl:if>
</xsl:template>

<!-- The kind of a translation, from its @method and @adapted:   -->
<!-- "translation", "machine translation" or "machine-assisted   -->
<!-- translation", then "and adaptation" when it is adapted too  -->
<xsl:template match="translation" mode="kind">
    <xsl:param name="capital" select="false()"/>
    <xsl:choose>
        <xsl:when test="@method = 'machine' and $capital">
            <xsl:text>Machine translation</xsl:text>
        </xsl:when>
        <xsl:when test="@method = 'machine'">
            <xsl:text>machine translation</xsl:text>
        </xsl:when>
        <xsl:when test="@method = 'machine-assisted' and $capital">
            <xsl:text>Machine-assisted translation</xsl:text>
        </xsl:when>
        <xsl:when test="@method = 'machine-assisted'">
            <xsl:text>machine-assisted translation</xsl:text>
        </xsl:when>
        <xsl:when test="$capital">
            <xsl:text>Translation</xsl:text>
        </xsl:when>
        <xsl:otherwise>
            <xsl:text>translation</xsl:text>
        </xsl:otherwise>
    </xsl:choose>
    <xsl:if test="@adapted = 'yes'">
        <xsl:text> and adaptation</xsl:text>
    </xsl:if>
</xsl:template>

<!-- A translator is written like an author -->
<xsl:template match="translator">
    <xsl:if test="preceding-sibling::translator">
        <xsl:text>, </xsl:text>
    </xsl:if>
    <xsl:choose>
        <xsl:when test="not(normalize-space(@url) = '')">
            <a href="{@url}" target="_blank">
                <xsl:apply-templates select="displayname"/>
            </a>
        </xsl:when>
        <xsl:otherwise>
            <xsl:apply-templates select="displayname"/>
        </xsl:otherwise>
    </xsl:choose>
</xsl:template>

<!-- English name of a project's language, from its xml:lang -->
<xsl:template match="project" mode="language-name">
    <xsl:variable name="code" select="substring-before(concat(@xml:lang, '-'), '-')"/>
    <xsl:choose>
        <xsl:when test="$code = 'fr'">French</xsl:when>
        <xsl:when test="$code = 'es'">Spanish</xsl:when>
        <xsl:when test="$code = 'pt'">Portuguese</xsl:when>
        <xsl:when test="$code = 'de'">German</xsl:when>
        <xsl:when test="$code = 'it'">Italian</xsl:when>
        <xsl:when test="$code = 'vi'">Vietnamese</xsl:when>
        <xsl:when test="$code = 'id'">Indonesian</xsl:when>
        <xsl:when test="$code = 'ja'">Japanese</xsl:when>
        <xsl:when test="$code = 'ko'">Korean</xsl:when>
        <xsl:when test="$code = 'zh'">Chinese</xsl:when>
        <xsl:when test="$code = 'mn'">Mongolian</xsl:when>
        <xsl:when test="$code = 'hu'">Hungarian</xsl:when>
        <xsl:when test="$code = 'ru'">Russian</xsl:when>
        <xsl:otherwise>
            <xsl:value-of select="@xml:lang"/>
        </xsl:otherwise>
    </xsl:choose>
</xsl:template>

<xsl:template match="author">
    <!-- issue newline for multiple author case -->
    <xsl:if test="preceding-sibling::author">
        <xsl:text>, </xsl:text>
    </xsl:if>
    <xsl:choose>
        <!-- hyperlinked -->
        <xsl:when test="not(normalize-space(@url) = '')">
            <a href="{@url}" target="_blank">
                <xsl:apply-templates select="displayname"/>
            </a>
        </xsl:when>
        <!-- plain -->
        <xsl:otherwise>
            <xsl:apply-templates select="displayname"/>
        </xsl:otherwise>
    </xsl:choose>
</xsl:template>


<!-- ################# -->
<!-- Badges, In Groups -->
<!-- ################# -->

<xsl:template match="recognition">
    <xsl:if test="@aim = 'yes'">
        <img class="badge award" title="AIM Approved" src="https://pretextbook.org/badges/aim.png"/>
    </xsl:if>
</xsl:template>

<xsl:template match="features">
    <!--  -->
    <xsl:if test="@printed-book = 'yes'">
        <img class="badge" title="Printed book" src="https://pretextbook.org/badges/printed-book.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@pdf = 'yes'">
        <img class="badge" title="PDF available" src="https://pretextbook.org/badges/redPDFadobe.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@videos = 'yes'">
        <img class="badge" title="Videos" src="https://pretextbook.org/badges/videos.jpg"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@webwork = 'yes'">
        <img class="badge" title="WeBWorK" src="https://pretextbook.org/badges/webwork.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@desmos = 'yes'">
        <img class="badge" title="Desmos" src="https://pretextbook.org/badges/desmos.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@geogebra = 'yes'">
        <img class="badge" title="Geogebra" src="https://pretextbook.org/badges/geogebra.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@reading-questions = 'yes'">
        <img class="badge" title="Reading Questions" src="https://pretextbook.org/badges/reading-questions.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@worksheets = 'yes'">
        <img class="badge" title="Worksheets" src="https://pretextbook.org/badges/worksheets.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@projects = 'yes'">
        <img class="badge" title="Projects" src="https://pretextbook.org/badges/projects.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@hints = 'yes'">
        <img class="badge" title="Hints" src="https://pretextbook.org/badges/hints.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@answers = 'yes'">
        <img class="badge" title="Student Answers" src="https://pretextbook.org/badges/answers.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@solutions = 'yes'">
        <img class="badge" title="Student Solutions" src="https://pretextbook.org/badges/solutions.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@accessible = 'yes'">
        <img class="badge" title="Accessible" src="https://pretextbook.org/badges/accessible.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@self-study = 'yes'">
        <img class="badge" title="Self Study" src="https://pretextbook.org/badges/self-study.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@group-activities = 'yes'">
        <img class="badge" title="Group Activities" src="https://pretextbook.org/badges/group-activities.jpg"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@instructor-solutions = 'yes'">
        <img class="badge" title="Instructor Solutions" src="https://pretextbook.org/badges/instructor-solutions.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@instructor-guide = 'yes'">
        <img class="badge" title="Instructor Guide" src="https://pretextbook.org/badges/instructor-guide.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@test-bank = 'yes'">
        <img class="badge" title="Test Bank" src="https://pretextbook.org/badges/test-bank.png"/>
    </xsl:if>
    <!--  -->
</xsl:template>

<xsl:template match="license">
    <!-- TODO: Presumes just one now.  To expand, fence @code, -->
    <!-- and adjust tests to be "contains()" fenced versions   -->
    <!--  -->
    <xsl:if test="@code = 'CC'">
        <img class="badge license" title="Creative Commons License" src="https://pretextbook.org/badges/cc.png"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@code = 'GFDL'">
        <img class="badge license" title="GNU Free Documentation License" src="https://pretextbook.org/badges/gfdl.png"/>
    </xsl:if>
    <xsl:if test="@code = 'MIT'">
        <img class="badge license" title="MIT Open Source License" src="https://pretextbook.org/badges/MiT_opensource.png"/>
    </xsl:if>
    <!--  -->
    <!-- 'undecided displays as traditional copyright -->
    <xsl:if test="(@code = 'all-rights') or (@code = 'undecided')">
        <img class="badge license" title="All Rights Reserved" src="https://pretextbook.org/badges/copyright.jpg"/>
    </xsl:if>
    <!--  -->
    <xsl:if test="@code = 'public'">
        <img class="badge license" title="Public Domain" src="https://pretextbook.org/badges/public.png"/>
    </xsl:if>
    <!--  -->
    <!-- No specification is traditional copyright, source should be 'undecided' -->
    <xsl:if test="normalize-space(@code) = ''">
        <img class="badge license" title="All Rights Reserved" src="https://pretextbook.org/badges/copyright.jpg"/>
    </xsl:if>
    <!--  -->
</xsl:template>


<!-- ############# -->
<!-- Knowled Items -->
<!-- ############# -->

<xsl:template match="description">
    <xsl:variable name="id">
        <xsl:value-of select="../@xml:id"/>
        <xsl:text>-description</xsl:text>
    </xsl:variable>
    <a data-knowl="" class="id-ref" data-refid="hk-{$id}" title="Description">
        <!-- space after "onesentence" could be controlled by CSS -->
        <xsl:text> </xsl:text>
        <xsl:text>Read more</xsl:text>
    </a>
    <div class="description-knowl" id="hk-{$id}">
        <article class="description">
            <xsl:copy-of select="*"/>
        </article>
    </div>
</xsl:template>

<xsl:template match="awards">
    <xsl:variable name="id">
        <xsl:value-of select="../@xml:id"/>
        <xsl:text>-awards</xsl:text>
    </xsl:variable>
    <a data-knowl="" class="id-ref" data-refid="hk-{$id}" title="awards">
        <!-- space after "onesentence" could be controlled by CSS -->
        <xsl:text> </xsl:text>
        <xsl:text>Awards</xsl:text>
    </a>
    <div class="awards-knowl" id="hk-{$id}">
        <article class="awards">
            <xsl:copy-of select="*"/>
        </article>
    </div>
</xsl:template>


<!-- ################## -->
<!-- Summary Statistics -->
<!-- ################## -->

<xsl:template match="register" mode="summary-stats">
    <xsl:variable name="total" select="count(project)"/>
    <!-- Total Projects -->
    <p>
        <xsl:value-of select="$total"/>
        <xsl:text> projects:</xsl:text>
    </p>
    <table>
        <tr>
            <!-- Subjects -->
            <td style="vertical-align:top;padding-right:20px;">
                <xsl:text>Mathematics: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='math'])"/>
                <br/>
                <xsl:text>Statistics: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='statistics'])"/>
                <br/>
                <xsl:text>Computer Science: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='cs'])"/>
                <br/>
                <xsl:text>Engineering: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='engr'])"/>
                <br/>
                <xsl:text>Physics: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='physics'])"/>
                <br/>
                <xsl:text>Chemistry: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='chemistry'])"/>
                <br/>
                <xsl:text>Biology: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='biology'])"/>
                <br/>
                <xsl:text>Earth and Atmospheric Science: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='earth'])"/>
                <br/>
                <xsl:text>Science: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='science'])"/>
                <br/>
                <xsl:text>Music: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='music'])"/>
                <br/>
                <xsl:text>Writing: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='writing'])"/>
                <br/>
                <xsl:text>Languages: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='language'])"/>
                <br/>
                <xsl:text>Documentation: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='doc'])"/>
                <br/>
                <xsl:text>Expository: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='expository'])"/>
                <br/>
                <xsl:text>Miscellaneous: </xsl:text>
                <xsl:value-of select="count(project/character[@subject='misc'])"/>
                <br/>
            </td>
            <!-- Licenses -->
            <td style="vertical-align:top;padding-right:20px;">
                <xsl:text>CC License: </xsl:text>
                <xsl:value-of select="count(project/license[@code='CC'])"/>
                <br/>
                <xsl:text>GFDL License: </xsl:text>
                <xsl:value-of select="count(project/license[@code='GFDL'])"/>
                <br/>
                <xsl:text>MIT License: </xsl:text>
                <xsl:value-of select="count(project/license[@code='MIT'])"/>
                <br/>
                <xsl:text>All Rights Reserved: </xsl:text>
                <xsl:value-of select="count(project/license[@code='all-rights'])"/>
                <br/>
                <xsl:text>Public Domain: </xsl:text>
                <xsl:value-of select="count(project/license[@code='public'])"/>
                <br/>
                <xsl:text>Undecided/In-Progress: </xsl:text>
                <xsl:value-of select="count(project/license[@code='undecided']|project/license[normalize-space(@code)=''])"/>
                <br/>
            </td>
            <!-- Level -->
            <td style="vertical-align:top;">
                <xsl:text>Primary: </xsl:text>
                <xsl:value-of select="count(project/character[@level='primary'])"/>
                <br/>
                <xsl:text>Secondary: </xsl:text>
                <xsl:value-of select="count(project/character[@level='secondary'])"/>
                <br/>
                <xsl:text>Undergraduate, Lower-Division: </xsl:text>
                <xsl:value-of select="count(project/character[@level='ugld'])"/>
                <br/>
                <xsl:text>Undergraduate, Upper-Division: </xsl:text>
                <xsl:value-of select="count(project/character[@level='ugud'])"/>
                <br/>
                <xsl:text>Graduate: </xsl:text>
                <xsl:value-of select="count(project/character[@level='grad'])"/>
                <br/>
                <xsl:text>Research: </xsl:text>
                <xsl:value-of select="count(project/character[@level='research'])"/>
                <br/>
                <xsl:text>Not stated: </xsl:text>
                <xsl:value-of select="$total - count(project/character/@level)"/>
                <br/>
            </td>
        </tr>
    </table>
</xsl:template>


<!-- ######################### -->
<!-- Gallery: Single Projects  -->
<!-- ######################### -->

<!-- Generate poster image for a gallery exemplar -->
<xsl:template match="register" mode="gallery-image">
    <xsl:param name="exemplar"/>

    <!-- lookup project entry in the main database of projects -->
    <xsl:variable name="project" select="id($exemplar/@ref)"/>

    <!-- URL as link from image -->
    <xsl:variable name="best-project-url">
        <xsl:apply-templates select="$project" mode="gallery-best-url">
            <xsl:with-param name="exemplar" select="$exemplar"/>
        </xsl:apply-templates>
    </xsl:variable>
    <div class="posterbox">
    <a href="{$best-project-url}" target="_blank">
        <img class="poster" src="{$exemplar/@poster}"/>
    </a>
</div>
</xsl:template>

<!-- Generate simple list entry for a gallery exemplar -->
<xsl:template match="register" mode="gallery-info">
    <xsl:param name="exemplar"/>

    <!-- lookup project entry in the main database of projects -->
    <xsl:variable name="project" select="id($exemplar/@ref)"/>

    <!-- Create complete title.  Documentation suggests no markup, -->
    <!-- but we do our best to capture and reproduce any HTML      -->
    <xsl:variable name="project-title">
        <xsl:copy-of select="$project/title/node()"/>
        <xsl:if test ="$project/subtitle/node()">
            <xsl:text>: </xsl:text>
            <xsl:copy-of select="$project/subtitle/node()"/>
        </xsl:if>
    </xsl:variable>
    <!-- URL as link from title -->
    <xsl:variable name="best-project-url">
        <xsl:apply-templates select="$project" mode="gallery-best-url">
            <xsl:with-param name="exemplar" select="$exemplar"/>
        </xsl:apply-templates>
    </xsl:variable>
    <!-- project's div -->
    <div class="book-summary">
        <div class="biblio">
            <!-- Title as hyperlink, always a good URL -->
            <a href="{$best-project-url}" class="title" target="_blank">
                <xsl:copy-of select="$project-title"/>
            </a>
            <xsl:if test="$project/author">
                <xsl:text>, </xsl:text>
            </xsl:if>
            <span class="authors">
                <xsl:apply-templates select="$project/author"/>
            </span>
        </div>
        <!-- "onesentence" is from gallery info -->
        <span class="blurb">
            <xsl:copy-of select="$exemplar/onesentence/node()"/>
        </span>
    </div>
</xsl:template>

<!-- URL preference for gallery exemplar -->
<xsl:template match="project" mode="gallery-best-url">
    <xsl:param name="exemplar"/>

    <!-- Consult $exemplar for choice of @landing or @html -->
    <xsl:choose>
        <xsl:when test="$exemplar/@best-url = 'landing'">
            <xsl:value-of select="normalize-space(sites/@landing)"/>
        </xsl:when>
        <xsl:when test="$exemplar/@best-url = 'html'">
            <xsl:value-of select="normalize-space(sites/@html)"/>
        </xsl:when>
    </xsl:choose>
</xsl:template>

</xsl:stylesheet>
