#import "main-defs.typ": AMSTeX, CC, ZZ, idx

#heading(
  level: 1,
  numbering: none,
  outlined: false,
  bookmarked: true,
)[Preface]

Cohomology of groups is a specialized topic, but it has figured prominently in
major developments in important areas of mathematics. Its roots lie in both
algebra and geometry. The algebraic side of the theory began early in the 20th
century in the work of Schur#idx("Schur") (@bib:Schur1904, @bib:Schur1907,
@bib:Schur1911). Schur studied what we now call $H^1 (G, CC^*)$ and
$H^2 (G, CC^*)$ in the context of the theory of projective representations#idx(
  "projective representations",
) of groups. A careful reading of his papers reveals intimations of much of the
modern theory. The Schur multiplier#idx("Schur multiplier") (Karpilovsky
@bib:Karpilovsky1987), which today we denote $H_2 (G, ZZ)$, is still an object
of fundamental importance in group theory with many interesting problems yet to
be resolved.

Schur's ideas were extended in the third and fourth decade of the 20th century
in the theory of group extensions#idx("group extension") (Schreier#idx(
  "Schreier",
) @bib:Schreier1926a, @bib:Schreier1926b; Baer#idx("Baer") @bib:Baer1934) and in
the theory of cross product algebras#idx("cross product algebra"). The latter
was important in the development of the part of number theory called class field
theory#idx("class field theory"). The foundations of class field theory was a
subject of great interest during this period, and that theory was put in
definitive form by Tate#idx("Tate"), making use of the cohomology of Galois
groups, about 1950.

During the late 1930s and early 1940s, it came to be realized that these
objects, arising in different areas, were cohomology groups of appropriate
topological spaces. Mac Lane#idx("Mac Lane") (@bib:MacLane1978) describes the
history of this exciting period which ultimately led to the development of
modern homological algebra. Many names are associated with important aspects of
these developments. Mac Lane credits Hopf#idx("Hopf") with beginning it all, but
Hurewicz#idx("Hurewicz"), Eckmann#idx("Eckmann"), Freudenthal#idx(
  "Freudenthal",
), Eilenberg#idx("Eilenberg"), Mac Lane, and others played important roles. Two
basic papers (Eilenberg and Mac Lane @bib:Eilenberg1947a, @bib:Eilenberg1947b)
were particularly influential in setting the algebraic theory in its modern form
as an analogue of the topological theory.

A history of the subject since that time would merit a book of its own. It had
ramifications in many different areas, and I will not pretend expertise in all
of these. My interest in the subject started when I was a graduate student,
working with John Tate, in the late 1950s. One of my main interests has been to
relate the structure of the cohomology ring of a finite group to the structure
of the group. Very little progress in this direction was made until Quillen#idx(
  "Quillen",
) (@bib:Quillen1971a, @bib:Quillen1971b, @bib:Quillen1971c) showed that the
Krull dimension#idx("Krull dimension") of the mod $p$ cohomology ring is the
maximal rank of any elementary abelian $p$-subgroup#idx(
  "elementary abelian p-subgroups",
  display: [elementary abelian $p$-subgroups],
). (This had been conjectured ten years earlier by Atiyah#idx("Atiyah"),
Swan#idx("Swan"), and myself---with help from John Thompson#idx("Thompson").)
Quillen's proof introduced very powerful methods to the theory, and these were
seized upon by Alperin#idx("Alperin") (Alperin and Evens @bib:Alperin1981) and
others in the theory of 'varieties of modules'#idx("variety of a module") which
exhibits deep and beautiful relations between the modular representation theory
of the group and the structure of its mod $p$ cohomology ring. However, there is
still much to be learned about how the structure of the group is reflected in
its cohomology.

Group cohomology may be developed in a variety of ways, each with its strengths
and weaknesses. The cohomology of a group $G$ is the cohomology of a topological
space $B_G$ called the classifying space#idx("classifying space") of that group,
so the subject may be considered part of algebraic topology. Classifying spaces
play an important role in algebraic topology. Many important results in group
cohomology have particularly elegant proofs in this context. In this text, I
have chosen to develop the subject from the perspective of _homological
algebra_. My motivation was to reach certain important topics relatively quickly
without assuming extensive background in algebraic topology or other subjects.
However, I should warn the reader that such a limited perspective is not
sufficient for a thorough understanding of the subject, particularly if one
hopes eventually to make one's own contributions.

I assume familiarity with the basic concepts of homological algebra as developed
in the texts on that subject by Cartan and Eilenberg, Hilton and Stammbach, or
Mac Lane. In particular, I assume the reader is familiar with the definitions of
Ext and Tor via resolutions, and may even have been introduced to some of the
basic concepts in group cohomology. Of course, some familiarity with finite
group theory is essential, although I tried to give references where possible
for what I used. For Chapter~@ch:spectral, the reader will be better off if he
or she has some experience with spectral sequences, but I have tried to
summarize the basic facts I need to use. For the variety theory in
Chapters~@ch:varieties to @ch:related, a basic grounding in commutative algebra
will be helpful. I have found the text by Atiyah and Macdonald (@bib:Atiyah1969)
useful for this purpose, but there are several other excellent sources. My
general philosophy about prerequisites has been to summarize as many of the
basic facts as practical and otherwise to give explicit references where needed.

The general organization of the book is as follows. Chapters~@ch:preliminaries
to @ch:subgroups develop the basics by building on concepts in homological
algebra. The idea of using appropriate resolutions is exploited to develop the
basic theory and to prepare the ground for later material about wreath products.
Chapters~@ch:wreath and @ch:norm are concerned with the cohomology of wreath
products and the theory of the norm map. The norm map is a kind of
multiplicative transfer which has not been exploited fully in the literature,
and perhaps this text will help to remedy that. Chapter~@ch:spectral discusses
the spectral sequence of a group extension. Chapters~@ch:varieties to
@ch:related develop variety theory and some of its applications. This material
requires familiarity with basic commutative algebra, particularly the spectrum
of a commutative ring. The exercises range from trivial verifications to
somewhat more challenging problems. Some theorems needed later in the text are
also included in the exercises, so the reader is advised to look at all of them
and to do as many as feasible.

There are three kinds of spectra used in commutative algebra and algebraic
geometry: the prime ideal spectrum#idx("spectrum"), the maximal ideal spectrum
when the base field is algebraically closed, and the space of algebra
homomorphisms of the ring into an arbitrary field. These are roughly equivalent
theories but differ in some details. The second alternative is popular since
assuming the field is algebraically closed simplifies many issues. Quillen chose
the third alternative, and that is in many ways the cleanest choice. I have
chosen to use the prime ideal spectrum because I wanted to include the case of
finite base field and also because it seemed to me that this choice was closest
to the underlying commutative algebra. At certain points in the theory, the
prime ideal spectrum does not suffice, so I resorted to the other theories
through the use of so-called 'geometric points'. The reader should be aware of
these distinctions when studying treatments by different authors since they may
mean different things by the same terms, and sometimes the statements or proofs
do not carry over from one approach to another without some elaboration.

Most of what appears in this book exists in the literature, but I have also
included some previously unpublished results. For example, some of the results
on the norm for abelian groups are new.

This book arose from a one quarter course I taught at Northwestern University,
and previous versions have been used successfully as a qualifying examination
topic for students in algebra and algebraic topology. If Northwestern were on
the semester system, I might have written a somewhat more expansive book.
Because of time constraints, I left out important results or just briefly hinted
at them in exercises. Of course, the reader should not stop with this book, so I
will recommend some other useful sources.

Brown's#idx("Brown") (@bib:Brown1982) book provides a leisurely presentation of
the elements of the subject and it develops much of the homological algebra
needed. I heartily recommend it as a supplement to Chapters~@ch:preliminaries to
@ch:subgroups of this book. Also, Brown gives an excellent treatment of many of
the geometric aspects of the theory.

Two earlier books on the use of homological methods in group theory, one by
Gruenberg#idx("Gruenberg") (@bib:Gruenberg1970) and one by Stammbach#idx(
  "Stammbach",
) (@bib:Stammbach1973), contain interesting material essentially disjoint from
anything discussed here.

I have made no attempt to discuss _Tate cohomology_#idx("Tate cohomology") which
pieces together the cohomology groups in positive degrees with the homology
groups in negative degrees (shifted down by 1). Tate cohomology plays a
specially important role in class field theory and also in studying the actions
of finite groups on topological spaces. See Brown (@bib:Brown1982) or
Chapter~XII of Cartan and Eilenberg (@bib:Cartan1956) for treatments of this
subject.

I have not even hinted at the use of group cohomology in algebraic number
theory. Starting points for learning about that would be the texts by Serre
(@bib:Serre1965b, @bib:Serre1979) or Cassels and Fröhlich (@bib:Cassels1967).

The problem of understanding Chern classes#idx("Chern classes") of unitary
representations of finite groups is still largely unsolved. The time may not yet
be right for a definitive book on this subject, and I have not made any attempt
to discuss it here. The text by Thomas (@bib:Thomas1986) provides a sampling of
some of what is known on this subject.

Steenrod's definition of the reduced power operations#idx(
  "Steenrod reduced powers",
) (Steenrod @bib:Steenrod1962) played an important role in my development of the
norm map#idx("norm"), and the latter may be viewed as a generalization of the
Steenrod operations. By appropriate use of the norm map, I was able to avoid the
use of reduced powers in this text, but the reader should be aware that
Steenrod's operations and the Steenrod algebra are of fundamental importance for
many aspects of the subject. Much of this is connected to the cohomology of the
symmetric group#idx("symmetric group, cohomology of"), another subject not
discussed in detail in this book.

Chapters~@ch:varieties to @ch:related of this book treat the theory of varieties
of modules in some detail, but my emphasis tends to suppress the role of
representation theory. Fortunately, Benson#idx("Benson") (@bib:Benson1991a,
@bib:Benson1991b) has written a comprehensive two volume work which covers all
the representation theory and relevant group cohomology. He has also included
several relevant topics from algebraic topology that would not otherwise be
accessible to readers not conversant with that subject.

I owe a debt of gratitude to many people who contributed to my being able to
write this book. Long ago, John Tate imbued me with certain points of view which
I have undoubtedly incorporated in this text without due attribution. Jon
Alperin got me involved with the mathematics leading to variety theory, which I
suspect could have proceeded quite well without my participation, but I am glad
that it did not. As is clear from the frequency with which their names appear in
the text, David Benson and Jon Carlson were responsible for much of the
mathematics I report on here, and they kindly shared many of their insights with
me at early stages in their development. In particular, I found Benson's first
book on the subject (Benson @bib:Benson1984) invaluable as a source in preparing
this text. Mark Feshbach and Stefan Jackowski each contributed ideas which have
simplified the exposition at crucial points. Finally, I should thank Leonard
Scott for generous help and forbearance.

Many people helped by correcting errors or suggesting ways to improve the
exposition. Particular thanks are due to Lisa Townsley Kulich, Anetta Bajer, and
Joseph Riesen. For the final version of this book, I owe an enormous debt to
Stephen Siegel. He went through the manuscript with a fine tooth comb correcting
errors small and large, and he was responsible for significant changes in the
text which clarified the logical organization of the material. Finally, I should
note that this book was typeset using #AMSTeX 2.0. The entire mathematical
community owes thanks to Donald~E. Knuth and his followers who have provided
powerful tools for producing finished works with minimal effort.

#grid(
  columns: (1fr, auto),
  inset: (top: 12pt),
  [Evanston\ 1991], [L. E.],
)
