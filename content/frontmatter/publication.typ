// The copyright page, as printed: italic lines, 8 on 9 pt, centred on the
// page. Text is placed by its baseline, as the positions of the printed
// page are those of the baselines; the catalogue data after the author's
// name are indented, and their items are set apart by wide spaces.
#let publication-page() = page(margin: 0pt, header: none, footer: none)[
  #set text(size: 8pt, style: "italic")
  #let line(dy, body, indent: 0mm) = place(
    top + left,
    dy: dy,
    block(width: 152mm, pad(left: indent, align(center, text(
      top-edge: "baseline",
      bottom-edge: "baseline",
      body,
    )))),
  )
  #let catalogue(dy, body) = line(dy, body, indent: 3.4mm)
  #let wide = h(0.6em)
  #line(24.2mm)[Oxford University Press, Walton Street, Oxford #text(
      style: "normal",
      number-type: "old-style",
      smallcaps[ox2 6dp],
    )]
  #line(28.1mm)[Oxford New York Toronto]
  #line(31.25mm)[Delhi Bombay Calcutta Madras Karachi]
  #line(34.45mm)[Petaling Jaya Singapore Hong Kong Tokyo]
  #line(37.6mm)[Nairobi Dar es Salaam Cape Town]
  #line(40.8mm)[Melbourne Auckland]
  #line(44.6mm)[and associated companies in]
  #line(47.85mm)[Berlin Ibadan]
  #line(54.25mm)[Oxford is a trade mark of Oxford University Press]
  #line(60.6mm)[Published in the United States]
  #line(63.8mm)[by Oxford University Press, New York]
  #line(70.1mm)[© Leonard Evens 1991]
  #line(76.45mm)[All rights reserved. No part of this publication may be
    reproduced,]
  #line(79.65mm)[stored in a retrieval system, or transmitted, in any form or by
    any means,]
  #line(82.85mm)[electronic, mechanical, photocopying, recording, or otherwise,
    without]
  #line(86mm)[the prior permission of Oxford University Press]
  #line(92.45mm)[A catalogue record for this book is available from the British
    Library]
  #line(98.8mm)[Library of Congress Cataloging in Publication Data]
  #line(102.6mm)[Evens, Leonard.]
  #catalogue(105.8mm)[The cohomology of groups/Leonard Evens.]
  #catalogue(108.95mm)[p.#wide cm.]
  #catalogue(112.1mm)[Includes bibliographical references and index.]
  #catalogue(115.25mm)[1\. Finite groups.#wide 2. Homology theory.#wide I.
    Title.]
  #catalogue(118.5mm)[QA171.E94#wide 1991#wide 512$prime$.2---dc20#wide
    91–17140]
  #line(125.55mm)[ISBN 0–19–853580–5]
  #line(132.6mm)[Text keyed by the author using TeX]
  #line(135.8mm)[Printed and bound in Great Britain by]
  #line(138.95mm)[Bookcraft Ltd., Midsomer Norton, Avon]
]
