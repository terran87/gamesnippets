-- Reuse limited hardware voices
Voice* acquireVoice() 
    for _, v in ipairs(voices) 
        if (!v.playing) return &v;

    return stealQuietest(voices);  -- <-- voice pool
