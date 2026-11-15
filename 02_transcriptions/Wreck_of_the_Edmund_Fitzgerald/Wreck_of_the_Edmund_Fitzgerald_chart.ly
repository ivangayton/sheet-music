\version "2.18.2"

\header {
  title = "Wreck of the Edmund Fitzgerald"
  subtitle = ""
  composer = "Gordon Lightfoot"
  tagline = \markup {
    \column {
      "Wreck of the Edmund Fitzgeral"
      "Chart by Ivan Buendia Gayton"
      "Summerland, BC, Canada, 2026"
    }
  }
}


global = {
  \time 6/4
  % Use spacer rests (s) to advance time if you have later time signature changes
   % Spans 4 measures of 6/4
}

melodyVerseI = \relative c' {
  s1*3/2 *6 r1*3/2 r2*2 r4 r8 c8
  c4 c c4 c c c c c 
  \repeat unfold 64 {r1} 
}

verseI = \lyricmode {
  The leg -- end lives on from the Chippewa on down
}

chorus = \lyricmode {
}

verseII = \lyricmode {
}

bridge = \lyricmode {  
}

head = \chordmode {
  \global
  a1. g d a g d a a 
}
longverse = \chordmode {
  a1 e:m g2 d a1 a
}
shortverse = \chordmode {
  a1 e:m g2 d a1
}
shorthead = \chordmode {
  a1 g d a 
}
beatdrop = \chordmode {
  a1
}


compchords = \chordmode {
  %\set chordChanges = ##t % if no change, don't show
  \head \break
  \longverse \break
  \longverse \break
  \longverse \break
  \longverse \break
  
  \shortverse \break
  \shortverse \break
  \shortverse \break
  \shortverse \break
  
  \shorthead \beatdrop \break
  
  \longverse \break
  \longverse \break
  \shortverse \break
  \shortverse \break
  
  \head \break
  
  \longverse \break
  \longverse \break
  \shortverse \break
  \shortverse \break
  
  \head \beatdrop\break
  
  }

voxstaff = \new Staff \with {
  %instrumentName = "Vocal" shortInstrumentName = "Vx"
} <<
  \global
  \set Staff.explicitClefVisibility = #'#(#f #t #t)
  \new Voice = "vox" { \autoBeamOff 
                       \melodyVerseI 
                       \melodyVerseI
  }
  \new Lyrics \lyricsto "vox" { 
    \verseI
  }
>>

\score {
  <<
    %\new FretBoards { \compchords }
    \new ChordNames { \compchords }
    \voxstaff
  >>
}


