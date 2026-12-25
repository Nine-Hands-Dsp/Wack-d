#pragma once
#include <juce_graphics/juce_graphics.h>

// Reduction d'image sans bords en escalier : le rendu logiciel de JUCE ne fait qu'un filtrage bilineaire,
// donc une image n'est jamais reduite de plus de 2x en une fois (moities successives, puis taille exacte).
namespace nh
{
inline juce::Image fitImage (const juce::Image& src, int w, int h)
{
    if (src.isNull() || w <= 0 || h <= 0) return {};
    if (src.getWidth() == w && src.getHeight() == h) return src;
    juce::Image cur = src;
    while (cur.getWidth() >= w * 2 && cur.getHeight() >= h * 2)
    {
        juce::Image half (juce::Image::ARGB, juce::jmax (1, cur.getWidth() / 2), juce::jmax (1, cur.getHeight() / 2), true);
        juce::Graphics g (half);
        g.setImageResamplingQuality (juce::Graphics::highResamplingQuality);
        g.drawImage (cur, half.getBounds().toFloat());
        cur = half;
    }
    juce::Image out (juce::Image::ARGB, w, h, true);
    juce::Graphics g (out);
    g.setImageResamplingQuality (juce::Graphics::highResamplingQuality);
    g.drawImage (cur, out.getBounds().toFloat());
    return out;
}
}
