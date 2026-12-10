using UnityEngine;
using Verse;

namespace HardenedRaids
{
    /// <summary>Textures du mod, chargées sur le thread principal au démarrage.</summary>
    [StaticConstructorOnStartup]
    public static class HRTextures
    {
        public static readonly Texture2D Claim = ContentFinder<Texture2D>.Get("UI/Designators/Claim", false) ?? BaseContent.BadTex;
    }
}
