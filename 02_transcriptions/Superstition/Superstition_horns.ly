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
\paper {
  markup-system-spacing.padding = #6
}

trumpet_riff = \relative c'' {
  r8 \appoggiatura ees f r16 \appoggiatura ees f r8 
  aes,16 bes c ees~ ees c f f |
  r8 f ees16 f r8 \appoggiatura ees c'8 aes8 f4 
}
trumpet_comp = \relative c'' {
  g4 r aes r | g4 r f r | f1 
}
punch = \relative c'' {
  | aes'16 aes aes r16 r4 r2 | 
}
trumpet_comp_low_end = \relative c'' {
  f1 | ees4 d c d8 f,~ | f4 r4 r2 | r1
}
trumpet_comp_high_end = \relative c'' {
  f1 | ees4 d c d8 f~ | f1 | ees4 d c d8 r |
}
outro = \relative c'' {
  <<
    {g4 r aes r | g4 r f r }
    \\
    {f1 | f1}
  >>
}
\score {
  \new Voice = "one" {
    \clef treble
    \numericTimeSignature
    \time 4/4
    \key c \minor
    \compressEmptyMeasures
    R1*4 ^"Drum intro"
    R1*8 ^"Intro riff"
    % Set beginning repeat style to winged
    \set Score.startRepeatBarType = #"[|:"
    %\set Score.doubleRepeatBarType = #":|][|:"
    \repeat volta 2 {
      R1*8  ^"Vocal"
      \break 
      \set Score.startRepeatBarType = #".|:"
      \repeat volta 2 {
        \trumpet_riff 
        \trumpet_riff
      } \break
      \trumpet_comp
      \punch
      \trumpet_comp_low_end \break
    % Set end repeat style to winged
    \set Score.endRepeatBarType = #":|]"
    }
    \trumpet_comp | r1
    R1*4 ^"Intro riff"
    R1*8 ^"Vocal" \break
    \repeat volta 2 {
      \trumpet_riff
      \trumpet_riff 
    } \break
    \trumpet_comp
    \punch
    \trumpet_comp_high_end \break
    \outro 
    \outro
    \trumpet_comp_high_end \break
    \repeat percent 4 {\trumpet_riff} \break
    \repeat percent 4 {\outro ^"Fade out" }
    
   
  }
  \layout { }
  \midi { }
}
