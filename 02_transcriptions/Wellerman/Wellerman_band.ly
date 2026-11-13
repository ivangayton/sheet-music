\version "2.18.2"
#(set-global-staff-size 22)

\header {
  title = "The Wellerman"
  subtitle = "A Sea Shanty!"
  composer = "Traditional"
  tagline = \markup {
    \column {
      "The Wellerman"
      "Homeschool Groove Concert Band"
      "Summerland, BC 2026"
    }
  }
}

% TRUMPET
trumpetpickup = \relative c' {
  \transposition bes
  r2 r4 r8 d8 
}
trumpetverse = \relative c' {
  \transposition bes
  d8 d16 d d8 f a8 a a8 a | bes8 g g d' d a a d, | 
  d8 d16 d d8 f a8 a a8 a | a8 g f e d4 r \break  
}
trumpetchorus = \relative c' {
  \transposition bes
  d'4 d8 r16 a c8 a a r16 a | bes8 g g d' d a a4 |
  d4 d8 r16 a c8 a a a | a8 g f e d4 r  \break
}
    
trumpetstaff = \new Staff \with {
      instrumentName = "B♭ Trumpet" shortInstrumentName = "Tr"
    } <<
      \new Voice = "Trumpet" { 
        \clef "treble"
        \autoBeamOn 
        \key d \minor
        \numericTimeSignature
        \time 4/4
        \set Staff.midiInstrument = "trumpet"
        \trumpetpickup 
        \trumpetverse \trumpetchorus
        \trumpetverse \trumpetchorus
      }
    >>

% BASS
basspickup = \relative c {
  r1 r1 r1 r1 g8 f ees d c4 r 
}
bassverse = \relative c, {
  c4. bes8 c4 r | aes4. bes8 c4 r | 
  c4. bes8 c4 r | g2 c | 
}
basschorus = \relative c {
  aes2 ees f c aes'2 ees g, c
}
bassstaff = \new Staff \with {
      instrumentName = "Bass" shortInstrumentName = "Bs"
    } <<
      \new Voice = "Bass" { 
        \clef "bass"
        \autoBeamOn 
        \key c \minor
        \numericTimeSignature
        \time 4/4
        \set Staff.midiInstrument = "electric bass (finger)"
        \basspickup \basschorus \bassverse
      }
    >>
    
% DRUMS
drumpickup = \relative c {
   \drummode {
    {
      \repeat unfold 4 bd4
    } 
  }
}
drumverse = \relative c {
   \drummode {
    << {
      \repeat unfold 16 {hh8 hh hh hh hh hh hh hh}
    } \\ {
      \repeat unfold 16 {bd4 sn bd sn} 
    } >>
  }
}
drumchorus = \relative c' {
}
drumstaff = \new DrumStaff \with {
      instrumentName = "Drum kit" shortInstrumentName = "Dr"
    } << {
      \set Staff.midiInstrument = "rock drums"
      \drumpickup \drumverse
  }
  >>
    
\score {
  <<
    \trumpetstaff
    \bassstaff
    \drumstaff
  >>
  \layout { 
    \context { \Staff \RemoveEmptyStaves }
    \override Score.TimeSignature.
    break-visibility = #all-invisible
  }
  \midi {
    \tempo 4 = 110
  }
}