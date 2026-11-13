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

melodyVerseI = \relative c' {
  \repeat unfold 64 {r1} 
}

verseI = \lyricmode {
}

chorus = \lyricmode {
}

verseII = \lyricmode {
}

bridge = \lyricmode {  
}

melodyChorus = \relative c' {
}

head = \chordmode {
  a1 g d a g d a a 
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
  \set Staff.explicitClefVisibility = #'#(#f #t #t)
  \new Voice = "vox" { \autoBeamOff 
                       \melodyVerseI 
                       \melodyChorus 
                       \melodyVerseI
                       \melodyChorus
  }
  \new Lyrics \lyricsto "vox" { 
  }
>>

\score {
  <<
    %\new FretBoards { \compchords }
    \new ChordNames { \compchords }
    \voxstaff
  >>
}


