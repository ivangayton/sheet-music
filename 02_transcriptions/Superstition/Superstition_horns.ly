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
  r8 \appoggiatura ees f r16 \appoggiatura ees f r8 
  aes,16 bes c ees~ ees c f f |
  r8 f ees16 f r8 \appoggiatura ees c'8 aes8 f4 
}

trumpet_comp = \relative c'' {
  g4 r aes r | g4 r f r | f1 | aes'16 aes aes r16 r4 r2 
}

trumpet_comp_low_end = \relative c'' {
  f1 | ees4 d c d8 f,~ | f4 r4 r2 | r1
}
trumpet_comp_high_end = \relative c'' {
  f1 | ees4 d c d8 f~ | f1 | ees4 d c d8 r |
}

\score {
  \new Voice = "one" {
    \clef treble
    \numericTimeSignature
    \time 4/4
    \key c \minor
    r1 r1 r1 r1 \break
    \repeat volta 2 {
      \trumpet_riff
      \trumpet_riff
    } \break
    \trumpet_comp
    \trumpet_comp_low_end \break
    \trumpet_comp
    \trumpet_comp_high_end \break
  }
  \layout { }
  \midi { }
}
