\version "2.18.2"
\header {
  title = "Superstition"
  subtitle = ""
  composer = "Stevie Wonder"
  tagline = \markup {
    \column {
      "Superstition horn section part"
      "Transcribed by Ivan Gayton"
      "Summerland, BC, Canada, 2026"
    }
  }
}

trumpet_riff = \relative c'' {
  r8 \appoggiatura e f r16 \appoggiatura e f r8 
  aes,16 b c ees~ ees c f f |
  r8 f ees16 f r8 \appoggiatura ees c'8 aes8 f4 | 
}

\score {
  \new Voice = "one" {
    \clef treble
    \numericTimeSignature
    \time 4/4
    \key f \minor
    r1 r1 r1 r1 \break
    \trumpet_riff \break
    \trumpet_riff
  }
  \layout { }
  \midi { }
}
