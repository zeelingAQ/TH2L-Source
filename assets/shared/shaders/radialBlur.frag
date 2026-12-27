#pragma header

uniform float cx;        // center x (0.0 to 1.0)
uniform float cy;        // center y (0.0 to 1.0)
uniform float blurWidth; // blur strength (0.0 = none, higher = stronger)

const int nsamples = 30;
const float blurStart = 1.0;

void main()
{
    vec2 center = vec2(cx, cy);
    vec2 uv = openfl_TextureCoordv;
    vec2 dir = uv - center;
    
    vec4 color = texture2D(bitmap, uv);
    
    float stepSize = blurWidth / float(nsamples - 1);
    
    for (int i = 1; i < nsamples; i++)
    {
        float scale = blurStart + float(i) * stepSize;
        vec2 sampleUV = center + dir * scale;
        color += texture2D(bitmap, sampleUV);
    }
    
    color /= float(nsamples);
    
    gl_FragColor = color;
}