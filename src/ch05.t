.ig
	ch05.t
	Typed by: Larry Kollar
	Marked up by: Larry Kollar
	Proofed on 8 Oct 2002
..
.so utp.mac
.utp
.chapter 5 "The \f(CBms\fP Macros" "Chapter" 1
.ix %begin [ms] macros %key ms macros
.LP
.page 104
The UNIX shell is a user interface for the kernel,
the actual heart of the operating system.
You can choose the C shell or Korn shell instead of the
Bourne-Again shell or Z shell,
without worrying about its effects on the
low-level operations of the kernel.
Likewise, a macro package is a user interface
for accessing the capabilities of the
.CW nroff /\c
.CW troff
formatters.
You can select the
.CW ms
or
.CW mm
macro packages
(as well as other packages that are available on some systems)
to use with
.CW nroff /\c
.CW troff .
.PP
The
.CW ms
package was the original Bell labs macro package,
and is available on many UNIX systems.
In addition, it is a less complex package,
so it is much easier to learn
the principles of macro design by studying
.CW ms
than by studying
.CW mm .
.PP
A third general-purpose package, called
.CW me ,
.ix me macros
is also distributed with Berkeley UNIX systems.
It was written by Eric Allman and is comparable to
.CW ms
and
.CW mm .
(Mark Horton writes us:
I think of
.CW ms
as the FORTRAN of
.CW nroff ,
.CW mm
as the
.CW PL/I ,
and
.CW me
as the Pascal).
This book does not describe the
.CW me
package.
.PP
In addition, there are specialized packages\(em\c
.CW mv ,
for formatting viewgraphs,
.CW mptx ,
for formatting the permuted index found in the
.I "UNIX Reference Manual" ,
.CW man ,
for formatting the reference (manual) pages present
in nearly every Linux operating system, and
.CW mdoc ,
a more complex and structured set of macros
for displaying manual pages.
These packages are simple,
and the standard UNIX documentation covers them.
.PP
Regardless of which macro package you choose,
the formatter knows only to
replace each call of a macro with its definition.
The macro definition contains the set of requests
that the formatter executes.
Whether you supply that definition with
the text in the input file, or call a macro package,
is irrelevant to
.CW nroff /\c
.CW troff .
The formatter can be said to be oblivious
to the idea of a macro package.
.PP
You might not expect this rather freely structured
arrangement between a macro package and
.CW nroff /\c
.CW troff .
Macros are application programs of sorts.
They organize the types of functions
that you need to be able to do.
But
.CW nroff /\c
.CW troff
requests do the actual work.
.PP
In other words,
.CW nroff
and
.CW troff
provide basic formatting capabilities;
a macro package implements particular formats.
.page 105
If a macro doesn't work the way you expect,
its definition may have been modified.
It doesn't mean that
.CW nroff /\c
.CW troff
works differently on your system.
It is one thing to say\(lq
.CW nroff/troff
won't let me do it,\(rq
and another to say
\(lqI don't have the macro to do it
(but I could create it, perhaps).\(rq
.PP
A general-purpose macro package like
.CW ms
describes the format of various kinds of documents.
Each document presents its own specific problems,
and macros help to provide a simple and flexible solution.
The
.CW ms
macro package helps you format letters, proposals, memos,
technical papers, and reports.
.PP
For simple documents such as letters,
.CW ms
offers few advantages to the basic format requests
described in Chapter 4.
But as you begin to format more complex documents,
the advantage of working with a macro package,
and its specialized tools
for many of the formatting tasks you encounter, become obvious.
.PP
You an process a text file that contains
.CW ms
macros with either
.CW nroff
or
.CW troff ,
and display the output on a terminal screen or graphical preview,
or print it on a line printer, laser printer, or typesetter.
.
.Ah "Formatting a Text File with \f(CBms\fP"
.ix [ms] macros, invoking %key ms macros, invoking
.LP
If you want to format an
.CW ms
document for a line printer or for a terminal screen,
enter this command line:
.Ps
$ \f(CBnroff -ms\fP \fIfile(s)\fP
.Pe
.LP
To format for a laser printer or typesetter,
enter this command line:
.ix [troff] formatter, using~with [ms] %key troff formatter, using with [ms]
.Ps
$ \f(CBtroff -ms\fP \fIfile(s)\fP \f(CB|\fP \fIdevice postprocessor\fP
.Pe
.LP
Be sure to redirect the output to a file
or pipe it to the printer;
if you do not, the formatter sends your output to your terminal screen.
.
.Bh "Problems in Getting Formatted Output"
.LP
There are two ways for a program to handle errors.
One is to have the program terminate and issue an error message.
The other way is to have it keep going
in hopes that the problems won't
affect the rest of the output.
The
.CW ms
macros take the second approach.
.ix [ms] macros, error~handling %key ms macros, error handling
.ix errors, in~[ms] %key errors, in ms
.PP
In general,
.CW ms
does its best to carry on
no matter how scrambled the output looks.
Sometimes, the problems do get corrected within a page or two;
other times the problem continues, making the remaining pages worthless.
Usually, this is because the formatter had a problem
executing the macros or requests in the input file.
Most of the time, mismatched macro pairs cause input errors.
.PP
Because
.CW ms
allows formatting to continue unless the error is a \(lqfatal\(rq one,
error correction is characteristic of the
.CW ms
macro definitions.
Apart from the main function of the macro,
some of them, such as the paragraph macro,
also invoke another macro called
.CW \&.RT
to restore certain default values.
.page 106
.PP
Thus, if you forget to reset the point size or indentation,
you might notice that the problem continues for a while and then stops.
."
.Ah "Page Layout"
.ix page~layout, in~[ms] %key page layout, in~ms
.ix [ms] macros, page~layout %key ms macros, page layout
.ix formatting defaults, [ms] %key formatting defaults, ms
.LP
As suggested in the last chapter,
one of the most important functions of a macro package
is that it provides basic page layout defaults.
This feature makes it worthwhile to use a macro package
even if you don't
enter a single macro into your source file.
.PP
At the beginning of Chapter 4, we showed how
.CW nroff
alone formatted a sample letter.
If we format the same letter with
.CW ms ,
the formatter adjusts the text on a page
that has a default top and bottom margin of 1 inch,
a default left margin, or page offset, of about 1 inch,
and a default line length of 6 inches.
.ix [ms] macros, page~layout defaults %key ms macros, page layout defaults
.PP
You can change the default values
by modifying number registers:
.RS
.TS
tab (#);
lf(CW) l l .
LL##Line Length
HM##Header (top) Margin
FM##Footer (bottom) Margin
PO##Page offset (left margin)
.TE
.RE
.PP
For example, if you like larger top and bottom margins,
insert the following requests at the top of your file:
.Ps
\&.nr HM 1.5i
\&.nr FM 1.5i
.Pe
.PP
Some
.CW ms
macros use these registers internally,
to reset the formatter to its default state.
They do not take effect
until the formatter executes a \(lqreset\(rq macro.
.ix reset macro
.ix [ms] macros, reset macro %key ms macros, reset macro
In the case of
.CW HM
and
.CW FM ,
they do not take effect until the
next page unless you specify them at
the very beginning of the file.\**
.FS
These \(lqreset\(rq macros (those that call the internal macro
.CW .RT )
.ix [.RT] macro ([ms]) %key RT macro (ms)
.ix [ms] macros, [.RT] macro %key ms macros, RT macro
include
.CW .LP ,
.CW .PP ,
.CW .IP ,
.CW .QP ,
.CW .SH ,
.CW .NH ,
.CW .RS ,
.CW .RE ,
.CW .TS ,
and
.CW .TE .
In the original version,
the very first reset macro calls a special initialization macro called
.CW \&.BG ,
.ix [.BG] macro ([ms]) %key BG macro (ms)
.ix [ms] macros, [.BG] macro %key ms macros, BG macro
used only once, on the first page.
This macro prints the cover sheet, if any
(see \(lqCover Sheet Macros\(rq later
in this chapter), as well as performing some special first-page
initialization.
.CW Groff
uses the first call of a paragraph
or cover page macro
to begin initialization.
Thus, you should always start a
.CW "groff -ms"
document with either a cover macro or a call to
.CW \&.LP .
.FE
.
.Ah Paragraphs
.ix paragraphs, [ms] macros %key paragraphs, ms macros
.ix %begin [ms] macros, paragraphs %key ms macros, paragraphs
.LP
As we saw in the last chapter,
paragraph transitions are natural candidates for macros
because each paragraph generally requires
.ig
	The original printed book had (spacing, indentation,)
	which is incorrect.  Fixed.
	-- Michael Hobgood
..
several requests (like spacing and indentation) for proper formatting.
.PP
There are four paragraph macros in
.CW ms :
.page 107
.RS
.TS
tab (#);
lf(CW) l l .
\&.LP##Block paragraph
\&.PP##First line of paragraph indented
\&.QP##Paragraph indented from both margins
\&.IP##Paragraph with hanging indent (list item)
.TE
.RE
.PP
The
.CW .LP
.ix %begin [.LP] macro ([ms]) %key LP macro ms
.ix %begin [ms] macros, [.LP] macro %key ms macros, LP macro
macro produces a justified, block paragraph.
This is the type of paragraph used for most technical documentation.
The
.CW .PP
.ix %begin [.PP] macro ([ms]) %key PP macro ms
.ix %begin [ms] macros, [.PP] macro %key ms macros, PP macro
macro produces a paragraph with a temporary indent for the first line.
This paragraph type is common in
published books and magazines, as
well as in typewritten correspondence.
.PP
Let's use the same letter to illustrate the use of these macros.
In the original example (in Chapter 4), we left blank lines between
paragraphs, producing an effect similar to that produced by the
.CW .LP
macro.
.PP
In contrast,
.CW .PP
produces a standard indented paragraph.
Let's code the letter using
.CW .PP
macros.
Because this is a letter, let's also disable justification with an
.ix justification, [ms] macros %key justification, ms macros
.CW .na
request.
And of course, we want to print the address block in no-fill mode,
as shown in Chapter 4.
Figure 5-1 shows the coded letter and Figure 5-2 shows the formatted
output.
.ix %end [.LP] macro ([ms]) %key LP macro ms
.ix %end [.PP] macro ([ms]) %key PP macro ms
.ix %end [ms] macros, [.LP] macro %key ms macros, LP macro
.ix %end [ms] macros, [.PP] macro %key ms macros, PP macro
.KF
.Fs
.Ps
\&.ad r
April 1, 1987
\&.sp 2
\&.ad
\&.nf
Mr. John Fust
Vice President, Research and Development
Gutenberg Galaxy Software
Waltham, Massachusetts 02159
\&.fi
\&.sp
\&.na
Dear Mr. Fust:
\&.PP
In our conversation last Thursday, we discussed a documentation
project that would produce a user's manual on the Alcuin
product.  Yesterday, I received the product demo and other
materials that you sent me.
\&.PP
Going through a demo session gave me a much better understanding
of the product.  I confess to being amazed by Alcuin.
Some people around here, looking over my shoulder, were also
astounded by the illustrated manuscript I produced with Alcuin.
One person, a student of calligraphy, was really impressed.
\&.PP
In the next couple of days, I'll be putting together a written
plan that presents different strategies for documenting the
Alcuin product. After I submit this plan, and you have had time
to review it, let's arrange a meeting at your company to discuss
these strategies.
\&.PP
Thanks again for giving us the opportunity to bid on this
documentation project.  I hope we can decide upon a strategy
and get started as soon as possible in order to have the manual
ready in time for the first customer shipment. I look forward to
meeting with you towards the end of next week.
\&.sp
Sincerely,
\&.sp 3
Fred Caslon
.Pe
.Fe "Letter Coded with \f(CBms\fP Macros
.KE
.page 109
.KF
.Fs
.SS
.RS
.ft CW
.nf
                                       April 1, 1987
.sp 2
Mr. John Fust
Vice President, Research and Development
Gutenberg Galaxy Software
Waltham, Massachusetts 02159
.sp .3v
Dear Mr. Fust:
.sp .3v
     In our conversation last Thursday, we discussed
a documentation project that would produce a user's
manual on the Alcuin product. Yesterday, I received
the product demo and other materials that you sent
me.
.sp .3v
     Going through a demo session gave me a much
better understanding of the product.  I confess to
being amazed by Alcuin.  Some people around here,
looking over my shoulder, were also astounded by the
illustrated manuscript I produced with Alcuin.  One
person, a student of calligraphy, was really
impressed.
.sp .3v
     In the next couple of days, I'll be putting
together a written plan that presents different
strategies for documenting the Alcuin product.  After
I submit this plan, and you have had time to review
it, let's arrange a meeting at your company to dis-
cuss these strategies.
.sp .3v
     Thanks again for giving us the opportunity to
bid on this documentation project.  I hope we can
decide upon a strategy and get started as soon as
possible in order to have the manual ready in time
for the first customer shipment. I look forward to
meeting with you towards the end of next week.
.sp .3v
                                       Sincerely,
.sp 2
                                       Fred Caslon
.RE
.ft P
.fi
.sp
.SE
.Fe "Formatted Output"
.KE
.LP 0
.
.Bh "Spacing between Paragraphs"
.ix [ms] macros, spacing~between paragraphs %key ms macros, spacing between paragraphs
.ix paragraphs, spacing between ([ms]) %key paragraphs, spacing between ms
.LP
By default, with
.CW nroff ,
all of the paragraph macros produce a full space between paragraphs.
However, with
.CW troff ,
the paragraph macros output a blank space of 0.3v.
Basically, this means that a blank line outputs
one full space and the paragraph macros output about a third of that space.
.ix [ms] macros, vertical spacing %key ms macros, vertical spacing
.ix vertical spacing
Using
.CW groff ,
the
.CW \&.blm
request defines what macro
.CW groff
calls when it encounters a blank line.
So a request like
.Ps
\&.blm LP
.Pe
makes blank lines behave exactly like calling \[CB].LP\fP.
.PP
The number register
.CW PD (\c
.I "paragraph distance" )
defines the amount of spacing between paragraphs.
If you want to change the amount of space generated by any of the
paragraph macros, change the contents of this register.
.PP
For example, if you don't want to leave space between paragraphs
in the letter, put the following line at the start of your file:
.Ps
\&.nr PD 0
.Pe
.LP
The flexibility afforded by macro packages is a major advantage.
You can completely change the appearance of a coded document
by setting a few number registers at the start of a file
(as we'll see, this statement is even more true of
.CW mm
than of
.CW ms ).
.page 108
.
.Bh "Quoted Paragraphs"
.ix [ms] macros, quoted paragraphs %key ms macros, quoted paragraphs
.ix paragraphs, quoted ([ms]) %key paragraphs, quoted ms
.LP
Typically, a paragraph indented equally from the left and right margins
displays quoted material.
Use the
.CW .QP .
.ix [.QP] macro ([ms]) %key QP macro ms
.ix [ms] macros, [.QP] macro %key ms macros, QP macro
to specify a quoted paragraph.
For example:
.Ps
\&.QP
In the next couple of days, I'll be putting together a ...
.Pe
.page 110
The
.CW .QP
macro produces a paragraph indented on both sides.
To mark a quoted section longer than one paragraph,
use the pair of macros
.CW .QS
.ix [.QS] macro ([ms]) %key QS macro ms
.ix [ms] macros, [.QS] macro %key ms macros, QS macro
and
.CW .QE .
.ix [.QE] macro ([ms]) %key QE macro ms
.ix [ms] macros, [.QE] macro %key ms macros, QE macro
This is useful in reports and proposals
that quote at length from another source.
.Ps
\&.LP
I was particularly interested in the following comment
found in the product specification:
\&.QS
Users first need a brief introduction to what
the product does.  Sometimes this is more for the
benefit of people who haven't yet bought the
product, and are just looking at the manual.
However, it also serves to put the rest of the
manual, and the product itself, in
the proper context.
\&.QE
.Pe
.LP
The result of formatting is:
.sp .7v
.ig
	The original example did not have indents on both
	sides of the output.  Fixed.  To get the original
	display, just change .ll below from 4.75 to 5.2i
	--Michael Hobgood
..
.SS
.RS
.ft CW
.nf
I was particularly interested in the following comment
found in the product specification:
.RS
.ft CW
.fi
.ll 4.75i
Users first need a brief introduction to what the
product does. Sometimes this is more for the benefit
of people who haven't yet bought the product,
and are just looking at the manual.  However, it
also serves to put the rest of the manual, and the
product itself, in the proper context.
.RE
.RE
.sp
.SE
.sp .8v
.LP
Use the
.CW .QP
macro inside a
.CW .QS /\c
.CW .QE
block to break up paragraphs.
.
.Bh "Indented Paragraphs"
.ix [ms] macros, indented paragraphs %key ms macros, indented paragraphs
.ix paragraphs, indented ([ms]) %key paragraphs, indented ms
.ix hanging indents
.LP
The
.CW .IP
.ix [.IP] macro ([ms]) %key IP macro ms
.ix [ms] macros, [.IP] macro %key ms macros, IP macro
.ix %begin [.IP] macro ([ms]) %key IP macro ms
.ix %begin [ms] macros, [.IP] macro %key ms macros, IP macro
macro produces an entire paragraph indented from the left margin.
This is especially useful for constructing lists, in which
.ix lists, in [ms] %key lists, in ms
a mark of some kind
(e.g., a letter or number)
extends into the left margin.
We call these
.I "labeled item lists" .
.ix [ms] macros, labeled~item lists %key ms macros, labeled item lists
.PP
The
.CW \&.IP
macro takes three arguments.
The first argument is a text label;
if the label contains spaces, enclose it within quotation marks.
The second argument is optional
and specifies the amount of indentation;
the default is 5n.
Subsequent calls to
.CW \&.IP
use the last specified indent as the default.
Set the third argument to 0
to inhibit spacing before the indented paragraph.\**
.FS
.CW "Groff -ms"
does not support the third argument.
You can achieve the same effect
by saving the value of the
.CW PD
register, setting
.CW PD
to zero, then calling
.CW \&.IP .
Remember to restore the original version of
.CW PD
afterwards.
.FE
.PP
Item lists are useful in preparing command reference pages
that describe various syntax items,
and in glossaries that present a term in one column
and its definition in the other.
The following example shows a portion of the input file
for a reference page:
.page 111
.Ps
\&.IP figure 10
is the name of a cataloged figure.
If a figure has not been cataloged,
you need to use the LOCATE command.
\&.IP f:p
is the scale of the
figure in relation to the page.
\&.IP font
is the two-character abbreviation or
full name of one of the available fonts
from the Alcuin library.
.Pe
.LP
This produces the following item list (using non-\c
.CW "groff -ms" ):
.sp .7v
.SS
.Ps
figure     is the name of a cataloged figure.  If a figure
           has not been  cataloged,  you  need  to use the
           LOCATE command.
.sp
f:p        is the scale of the figure in relation  to  the
           page.
.sp
font       is the two-character abbreviation or full  name
           of one of the available fonts from  the  Alcuin
           library.
.Pe
.sp
.SE
.sp .8v
.LP
Specify
.CW .LP
or
.CW .PP
after the last item so the text following the list
is not also indented.
.PP
If you want to indent the label as well as the paragraph,
you can use the
.CW .in
request around the list.
The following example:
.Ps
\&.in 10
\&.IP figure 10
is the name of a cataloged figure.  If
a figure has not been cataloged, you need to use
the LOCATE command.
\&.in 0
.Pe
.LP
produces:
.sp .7v
.SS
.Ps
          figure     is the name of a  cataloged  figure.   If a
                     figure has not been cataloged,  you need to
                     use the LOCATE command.
.Pe
.sp
.SE
.sp .8v
.LP
You can specify an absolute or relative indent.
To achieve the effect of a nested list, use the
.CW .RS
(you can think of this as either
.I "relative start"
.ix [.RS] macro ([ms]) %key RS macro ms
.ix [ms] macros, [.RS] macro %key ms macros, RS macro
or
.I "right shift" )
and
.CW .RE
.I "relative end" "" (
.ix [.RE] macro ([ms]) %key RE macro ms
.ix [ms] macros, [.RE] macro %key ms macros, RE macro
or
.I retreat )
macros:
.page 112
.Ps
\&.IP font 10
is the two-character abbreviation or
full name of one of the available fonts
from the Alcuin library.
\&.RS
\&.IP CU
Cursive
\&.IP RS
Slanted
\&.RS
\&.IP LH 5 0
Left handed
\&.IP RH 5 0
Right handed
\&.RE
\&.IP BL
Block
\&.RE
.Pe
.LP
The labels on the second level line up with the
indented left margin of paragraphs on the first level.
.sp .7v
.SS
.Ps
font     is the two-character abbreviation or full name  of
         one   of  the  available  fonts  from  the  Alcuin
         library.
.sp
         CU   Cursive
.sp
         RS   Slanted
              LH   Left handed
              RH   Right handed
.sp
         BL   Block
.Pe
.sp
.SE
.sp .8v
.LP
One thing you need to watch out for in using the original
.CW \&.IP
macro is not to include space in the label argument.
Because of the way the macro is coded,
it can expand the space
while adjusting the finished line.
Thus, the first line may not line up with the rest.
For example:
.Ps
\&.IP "font name" 10
is the two-character abbreviation or full name . . .
.Pe
.LP
might produce the following:
.sp .7v
.SS
.Ps
font name     is the two-character  abbreviation  or full
             name of one of the available  fonts from the
             Alcuin library.
.Pe
.sp
.SE
.sp .8v
.page 113
.LP
To avoid this problem, use an unpaddable space
.ix unpaddable space
(a backslash followed by a space) to separate words in the
label argument to
.CW .IP .
This caution applies to many other formatting situations as well.
The
.CW "groff -ms"
macro does not have this issue, at least with the
.CW \&.IP
macro.
.PP
Automatically numbered and alphabetized lists are not
.ix [ms] macros, numbered lists %key ms macros, numbered lists
provided for in
.CW ms .
(Chapter 16 shows how to write your own macros for this).
However, by specifying the number or letter as a label, you
can make do with the
.CW .IP
macro.
For example:
.Ps
User-oriented documentation recognizes three things:
\&.in +3n
\&.IP 1) 5n
that a new user needs
to learn the system in stages, getting a sense of the
system as a whole while becoming proficient in performing
particular tasks;
\&.IP 2)
that there are different levels of users, and not
every user needs to learn all the capabilities
of the system in order to be productive;
\&.IP 3)
that an experienced user must be able to rely on
the documentation for accurate and thorough reference
information.
\&.in -3n
.Pe
.LP
This produces:
.sp .7v
.SS
.Ps
User-oriented documentation recognizes three things:
.sp
   1)   that a new  user  needs to  learn the  system in
        stages, getting  a  sense  of  the  system  as a
        whole  while  becoming  proficient in performing
        particular tasks;
.sp
   2)   that there are different levels  of  users,  and
        not every user needs to  learn  all the capabil-
        ities of the system in  order  to be productive;
.sp
   3)   that an experienced user must be able to rely on
        the  documentation  for  accurate  and  thorough
        reference information.
.Pe
.sp
.SE
.sp .8v
.LP
This indents the number three ens,
and indents the text five more ens.
(Note: If you are using
.CW nroff ,
you don't need to specify units on the indents.
However, if you are using
.CW troff ,
the default scaling for both the
.CW .IP
macro and the
.CW .in
requests shown in the previous example is ems.
Remember that you can append a scaling indicator to the
numeric arguments of most macros and
.CW troff
requests).
.ix %end [.IP] macro ([ms]) %key IP macro ms
.ix %end [ms] macros, [.IP] macro %key ms macros, IP macro
.ix %end [ms] macros, paragraphs %key ms macros, paragraphs
.
.Ah "Changing Font and Point Size"
.ix %begin [ms] macros, fonts %key ms macros, fonts
.LP
.page 114
When you format with
.CW nroff
and print on a line printer, you can put emphasis on
individual words or phrases by underlining or overstriking.
When you use
.CW troff
to send your output to a laser printer or typesetter,
you can specify variations of type, font, and point size
based on the capabilities of the output devices.
.
.Bh "Roman, Italic, and Bold Fonts"
.LP
Most typefaces have at least three fonts available:
roman,
.B bold ,
and
.I italic .
Normal body copy uses the roman font.
You can change temporarily to a bold or italic font for
.ix %begin fonts, changing ([ms]) %key fonts, changing (ms)
emphasis.
In Chapter 4, you learned how to specify font changes using the
.CW \&.ft
request and inline
.CW \ef
requests.
The
.CW ms
package provides a set of mnemonic macros for changing fonts:
.ix %begin [.B] macro ([ms]) %key B macro ([ms])
.ix %begin [ms] macros, [.B] macro %key ms macros, [.B] macro
.ix %begin [.I] macro ([ms]) %key I macro ([ms])
.ix %begin [ms] macros, [.I] macro %key ms macros, [.I] macro
.ix %begin [.R] macro ([ms]) %key R macro ([ms])
.ix %begin [ms] macros, [.R] macro %key ms macros, [.R] macro
.RS
.TS
tab(#);
lf(CW) l l .
\&.B##bold
\&.I##italic
\&.R##roman
\&.BI##bold italic (not supported in all versions)
.TE
.RE
.LP
Each macro prints a single argument in a particular font.
You might code a single sentence as follows:
.Ps
\&.B Alcuin
revitalizes an
\&.I age-old
tradition.
.Pe
.LP
The printed sentence has one word in bold and one in italic.
.sp .7v
.ne 4
.SS
.Ps
.ft R
\fBAlcuin\fP revitalizes an \fIage-old\fP tradition.
.ft CW
.Pe
.sp
.SE
.sp .8v
.LP
If you do not specify an argument, the selected font is current
until you explicitly change it:
.Ps
The art of
\&.B
calligraphy
\&.R
is
\&.I
beautiful
\&.R
handwriting;
.Pe
.LP
The example produces:
.sp .7v
.SS
.Ps
.ft R
The art of \fBcalligraphy\fP is \fIbeautiful\fP handwriting;\fP
.ft CW
.Pe
.sp
.SE
.sp .8v
.PP
.page 115
You've already seen that the first argument 
uses the selected font.
If you supply a second argument,
it prints in the previous font,
without spacing between the arguments.
These macros have a limit of two arguments, set off by a space;
a phrase must be enclosed within quotation marks to be
taken as a single argument.
A good use for the alternate argument is to supply punctuation,
especially because of the restriction that you cannot
begin a line with a period.
.Ps
its opposite is
\&.B cacography .
.Pe
.LP
This example produces:
.sp .7v
.SS
.Ps
.ft R
its opposite is \fBcacography\fP.
.ft CW
.Pe
.sp
.SE
.sp .8v
.LP
If the second argument is a word or phrase,
supply the spacing like this:
.Ps
The ink pen has been replaced by a
\&.I light " pen."
.Pe
.LP
This produces:
.sp .7v
.SS
.Ps
.ft R
The ink pen has been replaced by a \fIlight\fP pen.
.ft CW
.Pe
.sp
.SE
.sp .8v
.LP
If you are using
.CW nroff ,
specifying a bold font results in character overstrike;
specifying an italic font results in an underline
for each non-space character (not a continuous rule).
Overstriking and underlining can cause problems on
some printers and terminals.
.PP
The chief advantage of these macros over the corresponding
.CW troff
constructs is the ease of entry.
It is easier to type:
.Ps
\&.B calligraphy
.Pe
.LP
than:
.Ps
\\fBcalligraphy\\fP
.Pe
.LP
However, you'll notice that using these macros
changes the style of your input considerably.
As shown in the examples on the preceding pages,
these macros require you to code your input file
using short lines that do not resemble the resulting
filled output text.
.PP
Many
.CW nroff
and
.CW troff
users recommend this style,
which clearly divorces the form of the input
from the form of the output.
They recommend that you use macros like these,
rather than inline codes,
and to begin each sentence or clause
on a new line.
There are advantages in speed of editing,
and using source control systems,
since most edits happen by sentence or phrase.
However, there are others
(one of the authors included)
who find this style of input unreadable on the screen,
prefer to use inline codes,
and to keep the input file as readable as possible.
There is no difference in the output file.
.ix %end [.B] macro ([ms]) %key B macro ([ms])
.ix %end [ms] macros, [.B] macro %key ms macros, [.B] macro
.ix %end [.I] macro ([ms]) %key I macro ([ms])
.ix %end [ms] macros, [.I] macro %key ms macros, [.I] macro
.ix %end [.R] macro ([ms]) %key R macro ([ms])
.ix %end [ms] macros, [.R] macro %key ms macros, [.R] macro
.ix %end [ms] macros, fonts %key ms macros, fonts
.ix %end fonts, changing ([ms]) %key fonts, changing (ms)
.
.Bh "Using Aliases"
.ix using aliases
.ix aliases, using
.LP
Authors who are used to allowing the formatter
to make formatting decisions,
using short lines breaking at phrases and sentences,
have already begun learning to separate
content and styling.
For example, if you use the
.CW \&.I
macro to set text in italics,
how would someone working on your document
a few years in the future
know at a glance whether that italic text represented
emphasis, citation, or a new term?
.PP
Both
.CW groff
and some updated
.CW ditroff
variants support a new request,
.CW \&.als ,
to create an alias for an existing macro.
For example, you could include
.PS
\&.als EMPH I
\&.als CITE I
\&.als TERM I
.Pe
at the beginning of a document,
and all three would render to italics.
This is more than syntactic sugar;
you could for example use
.CW "grep ^\.TERM doc.tr"
to search your document for terms
and use the results to begin building a glossary
(or querying an existing glossary
to include only the terms used in that document).
In the future, if you decided to render
one of those elements differently,
you could replace the alias a new macro. 
.
.Bh Underlining
.ix underlining
.ix [ms] macros, underlining %key ms macros, underlining
.ix underlining, [ms] macros %key underlining, ms macros
.LP
.page 116
If you want to underline a single word,
regardless of whether you are using
.CW nroff
or
.CW troff ,
use the
.CW .UL
.ix [.UL] macro ([ms]) %key UL macro ms
.ix [ms] macros, [.UL] macro %key ms macros, UL macro
macro:
.Ps
the
\&.UL art
of calligraphy.
.Pe
.LP
It prints a continuous rule beneath the arguent.
You cannot specify more than a single word with this macro
unless you enclose the words in quotes:
.Ps
.UL "the art"
of calligraphy.
.PE
.
.Bh "Changing Point Size"
.ix %begin point~size
.ix %begin point~size, changing ([ms]) %key point size, changing ms
.LP
As discussed in Chapter 4,
you can change the point size and vertical spacing with the
.CW .ps
and
.CW .vs
requests.
However, if you do this in
.CW ms ,
the point size and vertical spacing revert to 10 and 12 points,
respectively, after the next paragraph macro.
This is because the paragraph macro,
in addition to other tasks,
resets the point size and vertical spacing
(along with various other values) to
default values stored in number registers.
.PP
The default point size and vertical spacing
for a document are kept in the registers
.CW PS
and
.CW VS ,
respectively.
If you want to change the overall point size or vertical spacing,
change the value in these registers
(the default values are 10 and 12, respectively).
For example, to change the body type to
8 points and the spacing to 10 points,
enter the following requests at the top of your document:
.Ps
\&.nr PS 8
.ig
	The next line in the printed book reads:
	\&.nr VS 12 which is wrong. It should be .nr VS 10
	to match the paragraph above.  Fixed.
	--Michael Hobgood
..
\&.nr VS 10
.Pe
.LP
At the top of a document,
before calling any paragraph or cover page macro,
these settings take effect immediately.
Otherwise, the formatter recognizes the new values
at the next paragraph macro.
If you need both immediate and long-lasting effects,
you may need a construct like:
.Ps
\&.ps 8
\&.nr PS 8
.ig
	These next two lines are wrong.  They are supposed to be
	a continuation of the above material, which also had an
	error. The read: .vs 12 and .nr BS 12, but the number should
	be 10 in each case.  Fixed.
	--Michael Hobgood
..
\&.vs 10
\&.nr VS 10
.Pe
.LP
There are also several macros for making local point size changes.
.ix %begin [.LG] macro ([ms]) %key LG macro ms
.ix %begin [ms] macros, [.LG] macro %key ms macros, LG macro
.ix %begin [.NL] macro ([ms]) %key NL macro ms
.ix %begin [ms] macros, [.NL] macro %key ms macros, NL macro
.ix %begin [.SM] macro ([ms]) %key SM macro ms
.ix %begin [ms] macros, [.SM] macro %key ms macros, SM macro
.ix %begin [ms] macros, point~size %key ms macros, point size
The
.CW .LG
macro increases the current point size by 2 points; the
.CW .SM
macro decreases the point size by 2 points.
The new point size remains in effect until you change it,
or until the next paragraph.
The
.CW .NL
macro changes the point size back to its default or normal setting.
For example:
.Ps
\&.LG
Alcuin
\&.NL
is a graphic arts product for
\&.SM
UNIX
\&.NL
systems.
.Pe
.page 117
.LP
This produces the following line:
.sp .7v
.SS
.Ps
.ft R
.ps 10
\s+2Alcuin\s0 is a graphic arts product for \s-2UNIX\s0 systems.
.ft CW
.ps 9
.Pe
.sp
.SE
.sp .8v
.PP
The
.CW .LG
and
.CW .SM
macros increment or decrement the current point size by 2 points.
Because you change the point size relative to the current setting,
repeating a macro adds or subtracts 2 more points.
If you are going to change the point size by more than 2,
it makes more sense to use the
.CW .ps
request.
The
.CW .NL
macro uses the value of the number register
.CW PS
to reset the normal point size.
Its default value is 10.
.PP
In the following example, the
.CW .ps
request changes the point size to 12.
The
.CW .LG
and
.CW .SM
macros increase and decrease the point size relative to 12 points.
The
.CW .NL
macro at the end
changes the point size back to 10.
.Ps
\&.ps 12
\&.LG
Alcuin
\&.SM
is a graphic arts product for
\&.SM
UNIX
\&.LG
systems.
\&.NL
.Pe
.LP
It produces the following line:
.sp .7v
.SS
.Ps
.ft R
.\" remember, the Ps default is 9p
\s+5Alcuin\s0 \s+3is a graphic arts product for\s0 \s+1UNIX\s0 \s+3systems.\s0
.ft CW
.Pe
.sp
.SE
.sp .8v
.LP
A change in point size affects how much
vertical space you need for the larger or smaller characters.
Vertical spacing is usually 2 points larger than the point size
(10 on 12).
Use the vertical spacing request (\c
.CW \&.vs )
to temporarily change the vertical spacing, if necessary.
The next paragraph or section macro
resets the vertical spacing to the default defined in the
.CW VS
number register.
.ix %end [.LG] macro ([ms]) %key LG macro ms
.ix %end [ms] macros, [.LG] macro %key ms macros, LG macro
.ix %end [.NL] macro ([ms]) %key NL macro ms
.ix %end [ms] macros, [.NL] macro %key ms macros, NL macro
.ix %end [.SM] macro ([ms]) %key SM macro ms
.ix %end [ms] macros, [.SM] macro %key ms macros, SM macro
.ix %end [ms] macros, point~size %key ms macros, point size
.ix %end point~size
.ix %end point~size, changing ([ms]) %key point size, changing ms
.
.Ah Displays
.ix %begin [ms] macros, displays %key ms macros, displays
.ix %begin displays, in [ms] macros %key displays, in ms macros
.LP
A document often includes material\(emsuch as tables, figures, or
equations\(emthat are not part of the running text,
and must be kept together on the page.
In
.CW ms
and
.CW mm ,
such document elements are generically referred to as
.I displays .
.PP
The macros
.CW .DS ,
.ix %begin [ms] macros, [.DS] macro %key ms macros, DS macro
.ix %begin [.DS] macro ([ms]) %key DS macro ms
.CW .DE ,
.ix %begin [ms] macros, [.DE] macro %key ms macros, DE macro
.ix %begin [.DE] macro ([ms]) %key DE macro ms
.CW .ID ,
.ix [.ID] macro ([ms]) %key ID macro ms
.ix [ms] macros, [.ID] macro %key ms macros, ID macro
.CW .CD ,
.ix [.CD] macro ([ms]) %key CD macro ms
.ix [ms] macros, [.CD] macro %key ms macros, CD macro
.CW .BD ,
.ix [.BD] macro ([ms]) %key BD macro ([ms])
.ix [ms] macros, [.BD] macro %key ms macros, [.BD] macro
.CW .LD ,
.ix [.LD] macro ([ms]) %key LD macro ms
.ix [ms] macros, [.LD] macro %key ms macros, LD macro
and
.CW .RD
.ix [.RD] macro ([ms]) %key RD macro ms
.ix [ms] macros, [.RD] macro %key ms macros, RD macro
(\c
.CW Groff
extension)
handle displays in
.CW ms .
The display macros provide
.RS
.Ls B
.Li
adequate spacing before and after the display;
.Li
horizontal positioning of the display as a left-justified, indented, or
centered block;
.Li
proper page breaks, keeping the entire display together.
.Le
.RE
.page 118
.LP
The default action of the
.CW .DS
macro is to indent the block of text without filling lines:
.Ps
Some of the typefaces that are currently available are:
\&.DS
Roman
Caslon
Baskerville
Helvetica
\&.DE
.Pe
.LP
This produces:
.sp .7v
.SS
.Ps
Some of the typefaces that are currently available are:
.sp
     Roman
     Caslon
     Baskerville
     Helvetica
.Pe
.sp
.SE
.sp .8v
.PP
You can select a different format for a display by specifying a
left-justified or centered display with one of
the following arguments:
.RS
.TS
tab(#);
lf(CW) l l .
I##Indented (default)
L##Left-justified
C##Center each line
B##Block (center entire display)
R##Right-justified (Groff extension)
.TE
.RE
Note that the difference between, for example,
.CW "\&.DS I"
and
.CW \&.ID
is that the
.CW "\&.DS x"
form uses keeps to keep the display on one page, and the
.CW \&.ID
form allows the display to break across pages.
.PP
Use the
.CW L
argument to format an address block in a letter:
.Ps
\&.DS L
Mr. John Fust
Vice President, Research and Development
Gutenberg Galaxy Software
Waltham, Massachusetts 02154
\&.DE
.Pe
.LP
The display macro prevents these lines from being filled;
it \(lqprotects\(rq
the carriage returns entered in the file.
.PP
You can center a display in two ways:
center each individual line in the display (\c
.CW C ),
or center the entire display as a block (\c
.CW B ),
based on the longest line of the display.
.PP
The use of tabs often presents a problem outside of displays.
Format material with tabs in the input file
in no-fill mode, the default setting of the display macros.
The following table uses tabs to provide the spacing.
.page 119
.Ps
\&.DS L
Dates           Description of Task
.sp
June 30         Submit audience analysis
July 2          Meeting to review audience analysis
July 15         Submit detailed outline
August 1        Submit first draft
August 5        Return of first draft
August 8        Meeting to review comments
                and establish revisions
\&.DE
.Pe
.LP
This table appears in the output just as it looks in the file.
If this material had not been processed inside a display,
the columns would be improperly aligned.
.
.Bh "Static and Floating Displays"
.\" Neither groff nor OG M.E. Lesk's docs
.\" define LD/ID/BD/CD as floating kept,
.\" but rather turn off keep. I've
.\" rewritten this section accordingly. --LK 20261116
.LP
One of the basic functions of a display
is to make sure the displayed
material stays together on one page.
If the display is longer than the
distance to the bottom of the page,
the formatter does a page break
(assuming you used
.CW \&.DS
instead of one of the \f[CR]xD\fP macros)
before printing the display.
.PP
If the display is large,
causing a page break can leave a large block of
white space at the bottom of the page.
To avoid this problem,
.CW ms
provides a set of macros that turn off keep,
as well as macros for the
.I "static displays"
.ix displays, static ([ms]) %key displays, static ms
we've already discussed.
If a non-kept display doesn't fit on the page,
the formatter allows the display to break across pages.
You might need to use a non-kept display
for displays that run longer than a page.
.PP
We have already used
.CW .DS
and
.CW .DE
to mark the beginning and end of a static display.
To specify a non-kept display, the closing mark is the same but
a different macro marks the beginning:
.RS
.TS
tab(#);
lb lb lb
l lf(CW) lf(CW) .
Display type#Kept#Not kept
_
Indented#\&.DS I#\&.ID
Left justified#\&.DS L#\&.LD
Center each line#\&.DS C#\&.CD
Block center#\&.DS B#\&.BD
.TE
.RE
.LP
If there is enough room on the page to fit a static display,
the formatter would place it there,
and following lines would follow the display,
until reaching the end of the page.
Otherwise, the formatter forces a page break
and prints the display at the beginning of the next page.
A non-kept display would run to the end of the page,
then the formatter prints the remainder on the next page.
.PP
Static displays, especially longer ones,
can leave a great deal of blank space at the bottom of a page.
To avoid this, use a
.I "floating display" .
A floating display attempts to make the
best use of the available space on a page.
.PP
The macros called by the display macros to
control output of a block of text are available for other uses.
They are known as \(lqkeep and release\(rq macros.
.ix keep~and~release
The pair
.CW .KS /\c
.CW .KE
.ix [ms] macros, [.KS] macro %key ms macros, KS macro
.ix [.KS] macro ([ms]) %key KS macro ms
.ix [ms] macros, [.KE] macro %key ms macros, KE macro
.ix [.KE] macro ([ms]) %key KE macro ms
keep a block together and output it on the next available page.
The pair
.CW .KF /\c
.CW .KE
.ix [ms] macros, [.KF] macro %key ms macros, KF macro
.ix [.KF] macro ([ms]) %key KF macro ms
specify a floating keep;
the block saved by the keep can float and lines
of text following the block may appear before it in the text.
.PP
The formatter holds a floating display
until the next page,
while the formatter collects text following the display
to print on the current page.
To create a floating display,
wrap any of the non-kept display pairs in
.CW \&.KF /\c
.CW \&.KE
macros:
.Ps
\&.KF
\&.BD
[floating display]
\&.DE
\&.KE
.Pe
.ix %end [ms] macros, displays %key ms macros, displays
.ix %end [.DE] macro ([ms]) %key DE macro ms
.ix %end [.DS] macro ([ms]) %key DS macro ms
.ix %end [ms] macros, [.DE] macro %key ms macros, DE macro
.ix %end [ms] macros, [.DS] macro %key ms macros, DS macro
.ix %end displays, in [ms] macros %key displays, in ms macros
.
.Ah Headings
.ix %begin [ms] macros, headings %key ms macros, headings
.ix %begin headings, in [ms] %key headings, in ms
.LP
In
.CW ms ,
you can have numbered and unnumbered headings.
There are two heading macros:
.CW .NH
.ix %begin [.NH] macro ([ms]) %key NH macro ms
.ix %begin [ms] macros, [.NH] macro %key ms macros, NH macro
for numbered headings and
.CW .SH
.ix %begin [.SH] macro ([ms]) %key SH macro ms
.ix %begin [ms] macros, [.SH] macro %key ms macros, SH macro
for unnumbered section headings.
.PP
Let's first look at how to produce numbered headings.
The syntax for the
.CW .NH
macro is:
.Ps
\&.NH [\fIlevel\fP]
[\fIheading text\fP]
\&.LP
.Pe
.page 121
.LP
(The brackets indicate optional arguments).
You can supply a numerical value indicating the
.I level
of the heading.
Omitting the value for
.I level
prints a top-level heading.
The
.I "heading text"
begins on the line following the macro
and can extend over several lines.
You have to use one of the paragraph macros, either
.CW .LP
.ix [.LP] macro ([ms]) %key LP macro ms
.ix [ms] macros, [.LP] macro %key ms macros, [.LP] macro
or
.CW .PP ,
.ix [.PP] macro ([ms]) %key PP macro ms
.ix [ms] macros, [.PP] macro %key ms macros, [.PP] macro
after the last line of the heading.
For example:
.Ps
\&.NH
Quick Tour of Alcuin
\&.LP
.Pe
.LP
The result is a heading preceded by a first-level heading number:
.sp .7v
.SS
.Ps
1.  Quick Tour of Alcuin
.Pe
.sp
.SE
.sp .8v
.LP
The next time you use this macro,
it increments the heading number to 2,
and after that, to 3.
.PP
You can add levels by specifying a numeric argument.
A value of 2 indicates a second-level heading:
.Ps
\&.NH 2
Introduction to Calligraphy
\&.LP
.Pe
.LP
This prints the first second-level heading number:
.Ps
1.1  Introduction to Calligraphy
.Pe
.LP
When you specify another heading at the same level,
this automatically increments the heading number.
If the next heading is at the second level:
.Ps
\&.NH 2
Digest of Alcuin Commands
\&.LP
.Pe
.LP
.CW ms
produces:
.sp .7v
.SS
.Ps
1.2  Digest of Alcuin Commands
.Pe
.sp
.SE
.sp .8v
Each time you go to a new level,
the formatter appends .1 to the number representing the existing level,
and increments that number for each call at the same level.
When you back out of a level
(for instance, when you go from level 5\** to level 4),
.FS
If you have more than four levels of headings
in your document,
take a good look at your document structure
to see whether you can find other ways
to express that structure.
.FE
the formatter resets the counter for the level
(in this case level 5) to 0.
.PP
The macro for unnumbered headings is
.CW .SH :
.Ps
\&.SH
Introduction to Calligraphy
\&.LP
.Pe
.LP
You can intermix
unnumbered headings and numbered headings
without affecting the numbering scheme:
.page 122
.sp .7v
.SS
.Ps
1.  Quick Tour of Alcuin
.sp
Introduction to Calligraphy
.sp
1.1  Digest of Alcuin Commands
.Pe
.sp
.SE
.sp .8v
.LP
.CW Groff
extends the
.CW \&.SH
macro by supporting an optional
.I depth
argument.
This prints the unnumbered heading
in the type size of the heading level specified by
.I depth .
.PP
Headings are visible keys to your document's structure.
Their appearance can contribute significantly
to a reader recognizing that organization.
If you are using unnumbered headings,
you need to make headings stand out.
Using
.CW troff ,
you can use bolding, font size, rules, spacing,
and other techniques
(this book provides one example).
Using
.CW nroff ,
you can at least use bolding and rules
to distinguish headings from body text.
Using
.CW groff ,
you can use the number register
.CW GROWPS
to set the heading level
printed in the same point size as body text.
The
.CW PSINCR
number register is the size increment
for higher-level headings.
For example, if you set these registers:
.Ps
.nr GROWPS 4
.nr PSINCR 2p
.Pe
The formatter prints level 4 headings at 10 points
(assuming you use the default size),
level\~3 headings at 12\~points,
leve1\~2 headings at 14\~points, and
level\~1 headings at 16\~points.
.ix %end [.NH] macro ([ms]) %key NH macro ms
.ix %end [ms] macros, [.NH] macro %key ms macros, NH macro
.ix %end [.SH] macro ([ms]) %key SH macro ms
.ix %end [ms] macros, [.SH] macro %key ms macros, SH macro
.ix %end [ms] macros, headings %key ms macros, headings
.ix %end headings, in [ms] %key headings, in ms
.
.Ah "Cover Sheet Macros"
.ix %begin cover sheet macros
.LP
In their original incarnation at Bell Laboratories, the
.CW ms
macros formatted many internal AT&T documents.
Many of those macros controlled the format
of specific internal document types.
In some cases, those macros are
still present in copies of the
.CW ms
macros distributed outside of AT&T.
.PP
You have the option of specifying that your document contains
Engineer's Notes
.CW .EG ), (
an Internal Memorandum
.CW .IM ), (
a Memorandum for Record
.CW .MR ), (
a Memorandum for File
.CW .MF ), (
a Released Paper
.CW .RP ), (
a Technical Report
.CW .TR ), (
.ig
	The original has the above line reading:
	"Technical Reprint".  Larry originally had it
	typed as "Report".  I've changed this
	to match the original, but someone who
	knows for sure needs to set this straight.
	--Michael Hobgood

	I'm pretty sure it's Technical Report, as in
	"CSTR 128." So I've changed it back. -- Larry Kollar
..
or a letter
.CW .LT ). (
.PP
Many of these formats are quite useless outside of AT&T, unless you
customize them heavily for other institutions.
We prefer to ignore them.
.CW Groff
supports only the
.CW \&.RP
document type.
.PP
In general, what these document type macros control is
the appearance of the document's cover sheet.
Specify the content of that cover sheet
using the following macros:
.RS
.TS
tab(#);
lf(CW) l l .
\&.TL##Title
\&.AU##Author
\&.AI##Author's Institution
\&.AB##Abstract Start
\&.AE##Abstract End
.TE
.ix %begin [.AB] macro ([ms]) %key AB macro ms
.ix [ms] macros, [.AB] macro %key ms macros, [.AB] macro
.ix %begin [.AE] macro ([ms]) %key AE macro ms
.ix [ms] macros, [.AE] macro %key ms macros, [.AE] macro
.ix %begin [.AI] macro ([ms]) %key AI macro ms
.ix [ms] macros, [.AI] macro %key ms macros, [.AI] macro
.ix %begin [.AU] macro ([ms]) %key AU macro ms
.ix [ms] macros, [.AU] macro %key ms macros, [.AU] macro
.ix %begin [.TL] macro ([ms]) %key TL macro ms
.ix %begin [ms] macros, [.TL] macro %key ms macros, [.TL] macro
.RE
.LP
These macros are general enough that
you can still use them even if you
aren't from Bell Laboratories.
.PP
Each macro takes its data from the following line(s)
rather than from an argument.
For example:
.Ps
\&.TL
UNIX Text Processing
\&.AU
Dale Dougherty
\&.AU
Tim O'Reilly
.page 123
\&.AI
O'Reilly & Associates, Inc.
\&.AB
This book provides a comprehensive introduction to the major
UNIX text-processing tools.
It includes a discussion of
vi, ex, nroff, and troff, as
well as many other text-processing programs.
\&.AE
\&.LP
.Pe
.LP
Exactly how the output looks
depends on which document type you select.
If you don't specify any of the formats,
you get something like this:
.sp 2v
.ce 99
.LG
.B "UNIX Text Processing"
.NL
.sp 1.5v
.I
Dale Dougherty
.sp 0.5v
Tim O'Reilly
.R
.sp 0.5v
O'Reilly & Associates, Inc.
.sp 2
.I ABSTRACT
.ce 0
.sp 0.5v
.nr UTPPO \n(PO
.nr UTPLL \n(LL
.po 180p
.ll 3i
This book provides a comprehensive introduction to
the major UNIX text-processing tools. It includes a
discussion of
.CW "\|\|vi" ,
.CW "\|\|ex" ,
.CW "\|\|nroff" ,
and
.CW "\|\|troff" ,
as well as many other text-processing programs.
.br
.po \n[UTPPO]u
.ll \n[UTPLL]u
.sp 2v
.LP
You can specify as many title lines as you want following
.CW .TL .
Other cover sheet macros,
or any paragraph macro,
terminates the title.
.PP
For multiple authors, you can repeat
.CW .AU
and
.CW .AI
up to nine times.
.ix %end [.AB] macro ([ms]) %key AB macro ms
.ix %end [.AE] macro ([ms]) %key AE macro ms
.ix %end [.AI] macro ([ms]) %key AI macro ms
.ix %end [.AU] macro ([ms]) %key AU macro ms
.ix %end [.TL] macro ([ms]) %key TL macro ms
.ix %end [ms] macros, [.TL] macro %key ms macros, [.TL] macro
.PP
The formatter does not print the cover sheet until
it encounters a reset
(such as that caused by any of the paragraph or heading macros);
so if you want to print only a cover page,
conclude it with a paragraph macro even if
there is no following text.
.PP
If you use these macros
without one of the overall document
type macros like
.CW .RP ,
the formatter does not print the cover sheet
on its own page.
Instead, the text immediately follows.
Insert a
.CW .bp
if you want a separate cover sheet.
.ix %end cover sheet macros
.
.Ah "Miscellaneous Features"
.
.Bh "Putting Information in a Box"
.ix [ms] macros, drawing~a box %key ms macros, drawing a box
.ix drawing, boxes
.LP
Another way of handling special information is to place it in a box.
You can box
individual words for emphasis using the
.CW .BX
.ix [.BX] macro ([ms]) %key BX macro ms
.ix [ms] macros, [.BX] macro %key ms macros, BX macro
command:
.page 124
.Ps
To move to the next menu, press the
\&.BX RETURN
key.
.Pe
.LP
This draws a box around the word RETURN.
.Ps
To move to the next menu, press the
.BX RETURN
key.
.Pe
For better results, reduce the point size
of the boxed word.
.PP
You can enclose a block of material within a box
by using the pair of macros
.CW .B1
.ix [.B1] macro ([ms]) %key B1 macro ms
.ix [ms] macros, [.B1] macro %key ms macros, B1 macro
and
.CW .B2 :
.ix [.B2] macro ([ms]) %key B2 macro ms
.ix [ms] macros, [.B2] macro %key ms macros, B2 macro
.Ps
\&.B1
\&.B
\&.ce
Note to Reviewers
\&.R
\&.LP
Can you get a copy of a manuscript without annotations?
It seems to me that you should be
able to mark up a page with comments or
other scribbles while in Annotation Mode and
still obtain a printed copy without these marks.
Any ideas?
\&.sp
\&.B2
.Pe
.LP
This example produces the following boxed section in
.CW troff :
.sp 18p
.B1
.B
.ce
Note to Reviewers
.R
.LP
Can you get a copy of a manuscript without annotations?
It seems to me that you should be able to mark up a
page with comments or
other scribbles while in Annotation Mode and still
obtain a printed copy without these marks.
Any ideas?
.B2
.sp 15p
.LP 0
You may want to place boxed information
inside a pair of keep or display macros.
This prevents the box macro from breaking
if it crosses a page boundary.
If you use these macros with
.CW nroff ,
pipe its output through the
.CW col
postprocessor as described in Chapter 4.
.
.Bh Footnotes
.ix %begin [ms] macros, footnotes %key ms macros, footnotes
.ix %begin footnotes, [ms] macros %key footnotes, ms macros
Footnotes present special problems\(emthe
main is printing the text at
the bottom of the page.
The
.CW .FS
.ix %begin [ms] macros, [.FS] macro %key ms macros, [.FS] macro
.ix %begin [.FS] macro ([ms]) %key FS macro ms
macro indicates the start of the text for the footnote, and
.CW .FE
.ix %begin [ms] macros, [.FE] macro %key ms macros, [.FE] macro
.ix %begin [.FE] macro ([ms]) %key FE macro ms
indicates the end of the text for the footnote.
These macros surround the footnote text that
appear at the bottom of the page.
Put the
.CW .FS
macro on the line immediately following some kind of marker,
such as an asterisk, that you supply in the text and in the footnote.
.page 125
.Ps
\&... in an article on desktop publishing.*
\&.FS
* "Publish or Perish: Start-up grabs early page language
lead," Computerworld, April 21, 1986, p. 1.
\&.FE
.Pe
.LP
The formatter collects all the footnotes
and outputs them at the bottom of each page
underneath a short rule.
The footnote text uses a smaller type,
.ig
	The following line in part reads: " line length then"
	in the original printed book.  It should read:
	"line length than".  Fixed.
	--Michael Hobgood
..
with a slightly shorter line length than the body text.
You can change these if you want.
.PP
Footnotes in
.CW ms
use an
.CW nroff /\c
.CW troff
feature called
.I environments
.pdfhref L -D Chapter14 -P "(see " -A ), -- Chapter 14
that save parameters like line length or font that are set
inside a footnote independently of the body text.
So, for example, if you issued the requests:
.Ps
\&.FS
\&.ft B
\&.ll -5n
\&.in +5n
\fISome text\fP
\(ap
\(ap
\(ap
\&.FE
.Pe
.LP
the text within the footnote would be printed in boldface,
with a 5-en indent, and the line length would be shortened by 5 ens.
The text following the footnote would be
unaffected by those formatting requests.
However,
that special formatting again takes effect
in following footnotes.
.sp .7v
.SS
.Ps
\l'2.42i'
.br
\fB* "Publish or Perish: Start-up grabs early page language
lead,"\fP\|\fIComputerworld\fP,\|\fBApril 21, 1986, p. 1.\fP
.Pe
.sp
.SE
.sp .8v
.LP
If a footnote is too long to fit on one page,
it continues at the bottom of the next page.
.ix %end [.FE] macro ([ms]) %key FE macro ms
.ix %end [.FS] macro ([ms]) %key FS macro ms
.ix %end [ms] macros, [.FE] macro %key ms macros, [.FE] macro
.ix %end [ms] macros, [.FS] macro %key ms macros, [.FS] macro
.ix %end [ms] macros, footnotes %key ms macros, footnotes
.ix %end footnotes, [ms] macros %key footnotes, ms macros
.
.Bh "Two-Column Processing"
.ix %begin two-column processing, [ms] macros %key two-column processing, ms macros
.ix %begin [ms] macros, two-column processing %key ms macros, two-column processing
.LP
One of the nice features of the
.CW ms
macros is the ease with which you can create
multiple columns and format documents,
such as newsletters or data sheets, that are best suited to a
multicolumn format.
.PP
To switch to two-column mode, insert the
.CW .2C
.ix %begin [.2C] macro ([ms]) %key 2C macro ms
macro.
To return to single-column mode, use
.CW .1C .
.ix [ms] macros, [.1C] macro %key ms macros, [.1C] macro
.ix %begin [.1C] macro ([ms]) %key 1C macro ms
Because of the way two-column processing works in
.CW ms ,
you can switch to two-column mode in the middle of a page,
but switching back to a single column forces a page break.
(You'll understand the reason for this when we return to two-column
processing in Chapter 16).
.PP
The
.CW CW
.I "column width" ) (
number register stores the column width for two-column processing.
The default is
7/15th of the line length.
The
.CW GW
.I "gutter width" ) (
number register stores the gutter width between columns.
The default is
.page 126
1/15th of the line length.
By changing the values in these registers,
you can change the column and gutter width.
.PP
For more than two columns, you can use the
.CW .MC
.ix %begin [.MC] macro ([ms]) %key MC macro ms
.ix %begin [ms] macros, [.MC] macro %key ms macros, [.MC] macro
.ix %begin [ms] macros, multi-column processing %key ms macros, multi-column processing
.ix %begin multi-column processing
macro.
This macro takes two arguments,
the column width and the gutter width, and
creates as many columns as can fit in the line length.
For example, if the line length is 7 inches, the request:
.Ps
\&.MC 2i .3i
.Pe
.LP
would create three columns 2 inches wide, with a gutter of .3 inches
between the columns.
.PP
Again, use
.CW .1C
to return to single-column mode.
In some versions of
.CW ms ,
you can use the
.CW .RC
macro to break columns.
If you are in the left column,
following text goes to the top of the next column.
If you are in the right column,
.CW .RC
starts a new page.
If your installation does not support
.CW \&.RC ,
you can break columns by spacing past the end of the page
(no-spacing mode is in effect for column and page breaks,
so the formatter discards extra spacing).
.ix %end [.1C] macro ([ms]) %key 1C macro ms
.ix %end [.2C] macro ([ms]) %key 2C macro ms
.ix %end [.MC] macro ([ms]) %key MC macro ms
.ix %end [ms] macros, [.MC] macro %key ms macros, [.MC] macro
.ix %end [ms] macros, multi-column processing %key ms macros, multi-column processing
.ix %end [ms] macros, two-column processing %key ms macros, two-column processing
.ix %end multi-column processing
.ix %end two-column processing, [ms] macros %key two-column processing, ms macros
.
.Ah "Page Headers and Footers"
.ix footers
.ix headers
.ix [ms] macros, footers %key ms macros, footers
.ix [ms] macros, headers %key ms macros, headers
.LP
When you format a page with
.CW ms ,
the page macros instruct the formatter to provide several lines
at the top and the bottom of the page for a header and a footer.
Beginning with the second page,
a page number appears on a single line in the header
and prints only blank lines for the footer.
.PP
The
.CW ms
package lets you define strings that appear
in the header or footer.
You can place text in three locations in the header or footer:
left justified,
centered,
and right justified.
For example, we could place the name of the client,
the title of the document, and the date in the page header
and we could place the page number in the footer.
.sp .7v
.SS
.Ps
\&.ds LH GGS
\&.ds CH Alcuin Project Proposal
\&.ds RH \\*(DY
\&.ds CF Page %
.Pe
.sp
.SE
.sp .8v
You may notice that we use the string
.CW DY
.ix [ms] macros, date string %key ms macros, date string
to supply today's date in the header.
In the footer, we use a special symbol
.CW % ) (
.ix page~number
to access the current page number.
Here are the resulting header and footer:
.sp .7v
.SS
.nf
.ft CW
.ta 0.5i \n[.ll]u/2uC \n[.ll]u-0.5iR
	GGS	Alcuin Project Proposal	April 26, 1987
		\&.
		\&.
		\&.
		Page  2
.TA
.fi
.ft P
.sp
.SE
.sp .8v
.LP
Normally, you would define the
header and footer strings at the start of
the document, so they take effect throughout.
However, there is nothing to prevent you
from changing one or more of them from page to page.
(Changes to a footer string
.page 127
take effect on the same page;
changes to a header string take
effect at the top of the next page).
.
.Ah "Problems on the First Page"
.ix problems~on first page ([ms]) %key problems on first page (ms)
.ix [ms] macros, problems~on first page %key ms macros, problems on first page
.LP
Because
.CW ms
was originally designed to work with the cover sheet macros
.ix cover~sheet macros
and one of the standard Bell document types,
there are a number of problems that can
occur on the first page of a document that
doesn't use these macros.\**
.FS
This problem actually can occur on any page,
but most often on the first page.
.FE
.PP
First,
.CW ms
does not print headers on the first page,
nor is it apparent how to get
them printed there if you want them.
The trick is to invoke the internal
.CW \&.NP (\c
.ix [.NP] macro ([ms]) %key NP macro ms
.ix [ms] macros, [.NP] macro %key ms macros, [.NP] macro
.I "new page" )
macro at the top of your text.
This does not actually start a new page,
but executes the various
internal goings-on that normally take place at the top of a page.
.CW Groff
and some BSD-based versions of
.CW -ms
support the
.CW \&.P1 (\c
.I "Page 1" )
macro to do the same thing.
Either macro has to begin the file.
.PP
Second, it is not evident how to space down
from the top if you want to
start your text at some distance down the page.
For example, if you want to create your own title page, the sequence:
.Ps
\&.sp 3i
\&.ce
\es16The Invention of Movable Type\es0
.Pe
.LP
does not work.
.PP
The page top macro includes an
.CW .ns
.ix [.ns] request %key ns request
.ix [troff] formatter, [.ns] request %key troff formatter, [.ns] request
request, designed to ensure that all
leftover space from the bottom of one
page doesn't carry over to the next, so that all pages start evenly.
To circumvent this on all pages after the first one,
precede your spacing request with an
.CW .rs
.ix [.rs] request %key rs request
.ix [troff] formatter, [.rs] request %key troff formatter, [.rs] request
.I "restore spacing" ) (
request.
On the first page, a
.CW .fl
.ix [.fl] request %key fl request
.ix [troff] formatter, [.fl] request %key troff formatter, [.fl] request
request must precede a
.CW .rs
request.
.
.Ah "Extensions to ms"
.LP
In many ways, you can use
.CW ms
to get a head start
on defining your own macro package.
You can add many of the features missing in
.CW ms
with user-defined macros.
.ix macros, defining
We cover many of these features in Chapters 14 through 18,
where, for example, we show macros for formatting numbered lists.
.ix %end [ms] macros %key ms macros
.\" end of chapter 5
