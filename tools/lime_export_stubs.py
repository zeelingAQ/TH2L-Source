"""把官方 lime.ndll 里有、8.3.2 源码里没有的导出名，以显式 __declspec(dllexport) 桩的形式补进
ExternalInterface.cpp 末尾，只补符号名，不影响任何现有逻辑（这些符号官方有、我们源码里没实现）。
"""
import io, os, sys

FUNCS = [
    # (符号名, C++ 签名参数, 函数体)
    ('lime_window_set_vsync__2',        'void* window, int vsync',            ''),
    ('lime_window_set_vsync__prime',    'void* window, int vsync',            ''),
    ('lime_hl_window_set_vsync',        'void* window, int vsync',            ''),
    ('hlp_hl_window_set_vsync',         'void* window, int vsync',            ''),
    ('lime_system_get_performance_counter__0',  '',                          'return 0.0;'),
    ('lime_system_get_performance_counter__prime', '',                       'return 0.0;'),
    ('lime_hl_system_get_performance_counter',  '',                          'return 0.0;'),
    ('hlp_hl_system_get_performance_counter',   '',                          'return 0.0;'),
    ('lime_system_get_performance_frequency__0', '',                         'return 10000000.0;'),
    ('lime_system_get_performance_frequency__prime', '',                     'return 10000000.0;'),
    ('lime_hl_system_get_performance_frequency', '',                         'return 10000000.0;'),
    ('hlp_hl_system_get_performance_frequency',  '',                         'return 10000000.0;'),
    ('lime_system_get_display_orientation__1',  'int display',               'return 0;'),
    ('lime_system_get_display_orientation__prime', 'int display',            'return 0;'),
    ('lime_hl_system_get_display_orientation',  'int display',               'return 0;'),
    ('hlp_hl_system_get_display_orientation',   'int display',               'return 0;'),
    ('lime_joystick_get_num_trackballs__1',     'void* joystick',            'return 0;'),
    ('lime_joystick_get_num_trackballs__prime', 'void* joystick',            'return 0;'),
    ('lime_hl_joystick_get_num_trackballs',     'void* joystick',            'return 0;'),
    ('hlp_hl_joystick_get_num_trackballs',      'void* joystick',            'return 0;'),
    ('lime_alc_event_callback_soft__2',         'void* device, void* cb',    ''),
    ('lime_alc_event_callback_soft__prime',     'void* device, void* cb',    ''),
    ('lime_hl_alc_event_callback_soft',         'void* device, void* cb',    ''),
    ('hlp_hl_alc_event_callback_soft',          'void* device, void* cb',    ''),
    ('lime_alc_event_control_soft__3',          'void* device, int type, int enable', ''),
    ('lime_alc_event_control_soft__prime',      'void* device, int type, int enable', ''),
    ('lime_hl_alc_event_control_soft',          'void* device, int type, int enable', ''),
    ('hlp_hl_alc_event_control_soft',           'void* device, int type, int enable', ''),
    ('lime_alc_reopen_device_soft__3',          'void* device, void* name, void* hdl', ''),
    ('lime_alc_reopen_device_soft__prime',      'void* device, void* name, void* hdl', ''),
    ('lime_hl_alc_reopen_device_soft',          'void* device, void* name, void* hdl', ''),
    ('hlp_hl_alc_reopen_device_soft',           'void* device, void* name, void* hdl', ''),
    ('lime_font_set_size__2',                   'void* font, double size',   'return 0.0;'),
    # old openal-soft 1.16/1.17 API，现代 openal-soft 已删除，按名字补桩
    ('alGetBufferPtrSOFT',   'unsigned buf, int* fmt, int* ch, int* bits, int* len', ''),
    ('alGetBuffer3PtrSOFT',  'unsigned buf, void** l, void** r, void** b', ''),
    ('alGetBufferPtrvSOFT',  'unsigned buf, void** p', ''),
    ('alBufferCallbackSOFT', 'unsigned buf, int fmt, int rate, void* cb, void* ud, int flags', ''),
    ('alSourceQueueBufferLayersSOFT', 'unsigned src, int n, void* bufs', ''),
    ('alAuxiliaryEffectSlotPlaySOFT',  'unsigned slot', ''),
    ('alAuxiliaryEffectSlotPlayvSOFT', 'int n, void* slots', ''),
    ('alAuxiliaryEffectSlotStopSOFT',  'unsigned slot', ''),
    ('alAuxiliaryEffectSlotStopvSOFT', 'int n, void* slots', ''),
]

# 这些符号在 hxcpp git 下已经由 ExternalInterface.cpp / alSource.c 自己定义了，
# 再补桩就 LNK2005 multiply defined（2026-12-29 那轮就是这么挂的）。
# 只跳过确认冲突的，其余照旧补。
SKIP = frozenset([
    'lime_font_set_size__2',
    'lime_joystick_get_num_trackballs__1',
    'lime_joystick_get_num_trackballs__prime',
    'lime_hl_joystick_get_num_trackballs',
    'hlp_hl_joystick_get_num_trackballs',
    'alSourceQueueBufferLayersSOFT',
])

MARK = '// >>> lime-export-compat stubs'


def gen():
    out = ['', '', MARK, '// 由 tools/lime_export_stubs.py 生成：只为补齐导出名，与官方 lime.ndll 的导出表对齐。', '']
    out.append('#ifdef HX_WINDOWS')
    for name, args, body in FUNCS:
        if name in SKIP:
            continue
        ret = 'double' if 'performance_counter' in name or 'performance_frequency' in name or 'font_set_size' in name else ('int' if ('display_orientation' in name or 'trackballs' in name) else 'void')
        out.append('extern "C" __declspec(dllexport) %s %s (%s) { %s }' % (ret, name, args, body))
    out.append('#endif')
    return '\n'.join(out) + '\n'


def main(d):
    # 单独一个编译单元，避免与 lime / OpenAL 头里的声明冲突
    src = d + '/src/ExportCompat.cpp'
    if not os.path.exists(src):
        io.open(src, 'w', encoding='utf-8').write(gen())
        print('src/ExportCompat.cpp: wrote %d export stubs' % len(FUNCS))
    else:
        print('src/ExportCompat.cpp: already exists')
    # 挂到 Build.xml 的 lime 组里
    bx = d + '/Build.xml'
    s = io.open(bx, encoding='utf-8').read()
    anchor = '<file name="src/ExternalInterface.cpp" />'
    if 'src/ExportCompat.cpp' in s:
        print('Build.xml: already lists ExportCompat.cpp')
        return 0
    if anchor not in s:
        print('Build.xml: ERROR anchor not found')
        return 1
    s = s.replace(anchor, anchor + '\n\t\t<file name="src/ExportCompat.cpp" />', 1)
    io.open(bx, 'w', encoding='utf-8').write(s)
    print('Build.xml: added src/ExportCompat.cpp')
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1]))
