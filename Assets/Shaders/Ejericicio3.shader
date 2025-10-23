Shader "Unlit/Ejercicio3"
{
    Properties
    {
        _BaseColor ("Base Color", Color) = (1,1,1,1)
        _VignetteColor ("Vignette Color", Color) = (0,0,0,1)
        _Intensity ("Intensity", Range(0,1)) = 0.8
        _Power ("Power", Range(0.1,8)) = 2
    }

    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float4 vertex : SV_POSITION;
                float2 uv : TEXCOORD0;
            };

            float4 _BaseColor;
            float4 _VignetteColor;
            float _Intensity;
            float _Power;

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = v.uv;
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                float2 centeredUV = i.uv - 0.5;
                float dist = length(centeredUV);
                float vignetteFactor = pow(dist * 2.0, _Power);
                vignetteFactor = saturate(vignetteFactor * _Intensity);
                fixed4 finalColor = lerp(_BaseColor, _VignetteColor, vignetteFactor);

                return finalColor;
            }
            ENDCG
        }
    }
}
