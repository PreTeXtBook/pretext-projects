PreTeXt Projects
================

This repository is the catalog of projects authored and distributed with
[PreTeXt](https://pretextbook.org): textbooks and other books, and course
materials such as course notes and lab manuals.  It is used for:
* the [Gallery](https://pretextbook.org/gallery.html) of exemplary
  textbooks, the [Catalog](https://pretextbook.org/catalog.html) of books,
  and the [Course Materials](https://pretextbook.org/materials.html) page;
* statistics about the use of PreTeXt;
* recording each project's `document-id`, and checking that no two
  projects share one (below).


Adding or Correcting an Entry: Open an Issue
============================================

Anybody, author or not, can ask for a book to be added, or for an entry to
be corrected, by [opening an issue](https://github.com/PreTeXtBook/pretext-projects/issues).
There is no need to edit any file.

Issues are handled mostly by an AI assistant, with limited human
supervision.  So please make each issue **simple, clear and unambiguous**:

* One project per issue.
* Give the address of the book online, and of its source if public.
* Say exactly what to add or change, and where the book says so.  For
  example: "The licence is CC BY-SA 4.0, as the colophon states", or "The
  second edition is now at https://...; please point the entry there".
* For a new entry the address is usually enough: title, authors, licence,
  features and the rest are read from the book itself.  Do mention what the
  book cannot show, such as a printed edition, an instructor's guide or
  solutions manual, a test bank, or an approval or award.

Pull requests are welcome too, but not needed.


How the Catalog Is Organized
============================

* `src/` holds one file per project, written in the format of the annotated
  template `doc/model-project-entry.xml`, which **is** the documentation.
  Entry files carry no comments; their history is in `git`.
* `src/projects.xml` lists the books, for the Gallery and Catalog pages, and
  `src/materials.xml` the course materials, for the Course Materials page.
  `src/unlisted.xml` holds the entries that are not listed on the pages
  (below).
* `status/` holds one plain-text file per project: where the book and its
  source were last found, the source's commit and the build date seen at the
  last check, the project's `document-id`, and a line for every check.
  These let changes be found without starting over each time.
* `xsl/` holds the stylesheets for the pages:
  ```
  xsltproc -o gallery.html --xinclude xsl/gallery-catalog-html.xsl src/projects.xml
  xsltproc -o catalog.html --xinclude xsl/catalog-html.xsl src/projects.xml
  xsltproc -o materials.html --xinclude xsl/materials-html.xsl src/materials.xml
  ```


Listed and Unlisted Projects
============================

Every project the catalog finds gets an entry, but only some entries are
listed on the pages.

* A project whose pages carry a `<meta name="robots">` element has made a
  choice about search engines, and the catalog follows the choice: `index`
  lists the project, `noindex` leaves the project unlisted.  PreTeXt can
  write this element from the publication file
  ([PreTeXtBook/pretext#3339](https://github.com/PreTeXtBook/pretext/pull/3339)).
* Without that element, a project is listed when its author states its
  terms: a licence named in the book, in its source, or in its repository's
  licence file, or an explicit "All rights reserved".  A project that states
  nothing (no licence, only a copyright line, a licence left commented out
  in the source, or the template's licence with its copyright holder still
  "You") is not listed.
* Without that element, a project is also not listed when its pages cannot
  load their CSS: the stylesheet the pages link to is not found, as when
  the files of `_static/pretext/css` were not copied to the web server.
  Rebuilding the project with a current version of PreTeXt fixes the CSS.

Unlisted entries are kept in `src/unlisted.xml` and checked with all the
others.  An entry returns to its list when its project states a licence,
loads its CSS, or asks to be listed.  Each status file records what was
found, under `robots-meta`, `licence-statement`, `css` and `listing`.

To have a project listed, give it a licence (in a PreTeXt book, the
colophon is the usual place) and open an issue.


The `document-id`
=================

A PreTeXt project names itself with `docinfo/document-id` in its source.
The catalog records each project's `document-id` exactly as its author
gives it, or that it has none, in the project's status file.  It also
checks that no two projects share one, so that a project and its parts can
be identified across books, and in databases that hold many books, such as
Runestone's.

An entry's file name is separate from this.  It follows the template's
form: the lower-case name of the author (or organization), a dash, and an
upper-case initialism of the title, such as `beezer-FCLA`.


Copyright
=========

Copyright 2019  All Rights Reserved
Robert A. Beezer, David W. Farmer, Alex Jordan

This repository is used by the PreTeXt project to track projects authored
and distributed with PreTeXt.  By contributing edits, or new project files,
you agree to transfer your copyright interest to the individuals named above.


Plea
====

Thanks for your interest in, and use of, PreTeXt.  Having a comprehensive
and current catalog of existing projects helps others (readers, authors,
publishers, and supporters) understand the scope and nature of the project.
That in turn results in better software for everyone.
