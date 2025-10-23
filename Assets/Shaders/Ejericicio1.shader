Shader "Unlit/Ejericicio1"
{
    Properties
    {
        _BaseColor ("ColorBase ", Color) = (1,1,1,1)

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
            // make fog work

            #include "UnityCG.cginc"

            struct appdata
            {
                float4 vertex : POSITION;
            };

            struct v2f
            {
              
                float4 vertex : SV_POSITION;
            };

            uniform float4 _BaseColor; 

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
              
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
              

                return _BaseColor;
            }
            ENDCG
        }
    }
}
