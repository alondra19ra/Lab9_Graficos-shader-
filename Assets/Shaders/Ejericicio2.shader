Shader "Unlit/Ejericicio2"
{
    Properties
    {
        _BaseColorA ("ColorBaseA ", Color) = (1,1,1,1)
        _BaseColorB ("ColorBaseB ", Color) = (1,1,1,1)
        _Lerp("Lerp", Range (0,1)) = 0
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

            uniform float4 _BaseColorA; 
            uniform float4 _BaseColorB; 
            uniform float _Lerp;

            v2f vert (appdata v)
            {
                v2f o;
                o.vertex = UnityObjectToClipPos(v.vertex);
              
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
              

                return lerp(_BaseColorA,_BaseColorB,_Lerp) ;
            }
            ENDCG
        }
    }
}
