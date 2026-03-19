; ModuleID = 'marshal_methods.armeabi-v7a.ll'
source_filename = "marshal_methods.armeabi-v7a.ll"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [127 x ptr] zeroinitializer, align 4

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [254 x i32] [
	i32 42639949, ; 0: System.Threading.Thread => 0x28aa24d => 117
	i32 67008169, ; 1: zh-Hant\Microsoft.Maui.Controls.resources => 0x3fe76a9 => 33
	i32 72070932, ; 2: Microsoft.Maui.Graphics.dll => 0x44bb714 => 47
	i32 117431740, ; 3: System.Runtime.InteropServices => 0x6ffddbc => 110
	i32 165246403, ; 4: Xamarin.AndroidX.Collection.dll => 0x9d975c3 => 58
	i32 182336117, ; 5: Xamarin.AndroidX.SwipeRefreshLayout.dll => 0xade3a75 => 76
	i32 195452805, ; 6: vi/Microsoft.Maui.Controls.resources.dll => 0xba65f85 => 30
	i32 199333315, ; 7: zh-HK/Microsoft.Maui.Controls.resources.dll => 0xbe195c3 => 31
	i32 205061960, ; 8: System.ComponentModel => 0xc38ff48 => 89
	i32 280992041, ; 9: cs/Microsoft.Maui.Controls.resources.dll => 0x10bf9929 => 2
	i32 317674968, ; 10: vi\Microsoft.Maui.Controls.resources => 0x12ef55d8 => 30
	i32 318968648, ; 11: Xamarin.AndroidX.Activity.dll => 0x13031348 => 54
	i32 336156722, ; 12: ja/Microsoft.Maui.Controls.resources.dll => 0x14095832 => 15
	i32 342366114, ; 13: Xamarin.AndroidX.Lifecycle.Common => 0x146817a2 => 65
	i32 347068432, ; 14: SQLitePCLRaw.lib.e_sqlite3.android.dll => 0x14afd810 => 51
	i32 356389973, ; 15: it/Microsoft.Maui.Controls.resources.dll => 0x153e1455 => 14
	i32 374914964, ; 16: System.Transactions.Local => 0x1658bf94 => 119
	i32 379916513, ; 17: System.Threading.Thread.dll => 0x16a510e1 => 117
	i32 385762202, ; 18: System.Memory.dll => 0x16fe439a => 101
	i32 395744057, ; 19: _Microsoft.Android.Resource.Designer => 0x17969339 => 34
	i32 435591531, ; 20: sv/Microsoft.Maui.Controls.resources.dll => 0x19f6996b => 26
	i32 442565967, ; 21: System.Collections => 0x1a61054f => 86
	i32 450948140, ; 22: Xamarin.AndroidX.Fragment.dll => 0x1ae0ec2c => 64
	i32 469710990, ; 23: System.dll => 0x1bff388e => 121
	i32 498788369, ; 24: System.ObjectModel => 0x1dbae811 => 106
	i32 500358224, ; 25: id/Microsoft.Maui.Controls.resources.dll => 0x1dd2dc50 => 13
	i32 503918385, ; 26: fi/Microsoft.Maui.Controls.resources.dll => 0x1e092f31 => 7
	i32 513247710, ; 27: Microsoft.Extensions.Primitives.dll => 0x1e9789de => 42
	i32 539058512, ; 28: Microsoft.Extensions.Logging => 0x20216150 => 39
	i32 592146354, ; 29: pt-BR/Microsoft.Maui.Controls.resources.dll => 0x234b6fb2 => 21
	i32 627609679, ; 30: Xamarin.AndroidX.CustomView => 0x2568904f => 62
	i32 627931235, ; 31: nl\Microsoft.Maui.Controls.resources => 0x256d7863 => 19
	i32 672442732, ; 32: System.Collections.Concurrent => 0x2814a96c => 83
	i32 688181140, ; 33: ca/Microsoft.Maui.Controls.resources.dll => 0x2904cf94 => 1
	i32 706645707, ; 34: ko/Microsoft.Maui.Controls.resources.dll => 0x2a1e8ecb => 16
	i32 709557578, ; 35: de/Microsoft.Maui.Controls.resources.dll => 0x2a4afd4a => 4
	i32 713568204, ; 36: MauiApp1.dll => 0x2a882fcc => 82
	i32 722857257, ; 37: System.Runtime.Loader.dll => 0x2b15ed29 => 111
	i32 748832960, ; 38: SQLitePCLRaw.batteries_v2 => 0x2ca248c0 => 49
	i32 759454413, ; 39: System.Net.Requests => 0x2d445acd => 104
	i32 775507847, ; 40: System.IO.Compression => 0x2e394f87 => 98
	i32 777317022, ; 41: sk\Microsoft.Maui.Controls.resources => 0x2e54ea9e => 25
	i32 789151979, ; 42: Microsoft.Extensions.Options => 0x2f0980eb => 41
	i32 804715423, ; 43: System.Data.Common => 0x2ff6fb9f => 91
	i32 823281589, ; 44: System.Private.Uri.dll => 0x311247b5 => 107
	i32 830298997, ; 45: System.IO.Compression.Brotli => 0x317d5b75 => 97
	i32 904024072, ; 46: System.ComponentModel.Primitives.dll => 0x35e25008 => 87
	i32 926902833, ; 47: tr/Microsoft.Maui.Controls.resources.dll => 0x373f6a31 => 28
	i32 967690846, ; 48: Xamarin.AndroidX.Lifecycle.Common.dll => 0x39adca5e => 65
	i32 992768348, ; 49: System.Collections.dll => 0x3b2c715c => 86
	i32 1012816738, ; 50: Xamarin.AndroidX.SavedState.dll => 0x3c5e5b62 => 75
	i32 1019214401, ; 51: System.Drawing => 0x3cbffa41 => 96
	i32 1028951442, ; 52: Microsoft.Extensions.DependencyInjection.Abstractions => 0x3d548d92 => 38
	i32 1029334545, ; 53: da/Microsoft.Maui.Controls.resources.dll => 0x3d5a6611 => 3
	i32 1035644815, ; 54: Xamarin.AndroidX.AppCompat => 0x3dbaaf8f => 55
	i32 1036536393, ; 55: System.Drawing.Primitives.dll => 0x3dc84a49 => 95
	i32 1044663988, ; 56: System.Linq.Expressions.dll => 0x3e444eb4 => 99
	i32 1052210849, ; 57: Xamarin.AndroidX.Lifecycle.ViewModel.dll => 0x3eb776a1 => 67
	i32 1082857460, ; 58: System.ComponentModel.TypeConverter => 0x408b17f4 => 88
	i32 1084122840, ; 59: Xamarin.Kotlin.StdLib => 0x409e66d8 => 80
	i32 1098259244, ; 60: System => 0x41761b2c => 121
	i32 1118262833, ; 61: ko\Microsoft.Maui.Controls.resources => 0x42a75631 => 16
	i32 1168523401, ; 62: pt\Microsoft.Maui.Controls.resources => 0x45a64089 => 22
	i32 1178241025, ; 63: Xamarin.AndroidX.Navigation.Runtime.dll => 0x463a8801 => 72
	i32 1203215381, ; 64: pl/Microsoft.Maui.Controls.resources.dll => 0x47b79c15 => 20
	i32 1208641965, ; 65: System.Diagnostics.Process => 0x480a69ad => 93
	i32 1234928153, ; 66: nb/Microsoft.Maui.Controls.resources.dll => 0x499b8219 => 18
	i32 1260983243, ; 67: cs\Microsoft.Maui.Controls.resources => 0x4b2913cb => 2
	i32 1292207520, ; 68: SQLitePCLRaw.core.dll => 0x4d0585a0 => 50
	i32 1293217323, ; 69: Xamarin.AndroidX.DrawerLayout.dll => 0x4d14ee2b => 63
	i32 1324164729, ; 70: System.Linq => 0x4eed2679 => 100
	i32 1373134921, ; 71: zh-Hans\Microsoft.Maui.Controls.resources => 0x51d86049 => 32
	i32 1376866003, ; 72: Xamarin.AndroidX.SavedState => 0x52114ed3 => 75
	i32 1406073936, ; 73: Xamarin.AndroidX.CoordinatorLayout => 0x53cefc50 => 59
	i32 1408764838, ; 74: System.Runtime.Serialization.Formatters.dll => 0x53f80ba6 => 113
	i32 1430672901, ; 75: ar\Microsoft.Maui.Controls.resources => 0x55465605 => 0
	i32 1461004990, ; 76: es\Microsoft.Maui.Controls.resources => 0x57152abe => 6
	i32 1462112819, ; 77: System.IO.Compression.dll => 0x57261233 => 98
	i32 1469204771, ; 78: Xamarin.AndroidX.AppCompat.AppCompatResources => 0x57924923 => 56
	i32 1470490898, ; 79: Microsoft.Extensions.Primitives => 0x57a5e912 => 42
	i32 1480492111, ; 80: System.IO.Compression.Brotli.dll => 0x583e844f => 97
	i32 1493001747, ; 81: hi/Microsoft.Maui.Controls.resources.dll => 0x58fd6613 => 10
	i32 1514721132, ; 82: el/Microsoft.Maui.Controls.resources.dll => 0x5a48cf6c => 5
	i32 1543031311, ; 83: System.Text.RegularExpressions.dll => 0x5bf8ca0f => 116
	i32 1551623176, ; 84: sk/Microsoft.Maui.Controls.resources.dll => 0x5c7be408 => 25
	i32 1622152042, ; 85: Xamarin.AndroidX.Loader.dll => 0x60b0136a => 69
	i32 1624863272, ; 86: Xamarin.AndroidX.ViewPager2 => 0x60d97228 => 78
	i32 1636350590, ; 87: Xamarin.AndroidX.CursorAdapter => 0x6188ba7e => 61
	i32 1639515021, ; 88: System.Net.Http.dll => 0x61b9038d => 102
	i32 1639986890, ; 89: System.Text.RegularExpressions => 0x61c036ca => 116
	i32 1657153582, ; 90: System.Runtime => 0x62c6282e => 114
	i32 1658251792, ; 91: Xamarin.Google.Android.Material.dll => 0x62d6ea10 => 79
	i32 1677501392, ; 92: System.Net.Primitives.dll => 0x63fca3d0 => 103
	i32 1679769178, ; 93: System.Security.Cryptography => 0x641f3e5a => 115
	i32 1711441057, ; 94: SQLitePCLRaw.lib.e_sqlite3.android => 0x660284a1 => 51
	i32 1729485958, ; 95: Xamarin.AndroidX.CardView.dll => 0x6715dc86 => 57
	i32 1736233607, ; 96: ro/Microsoft.Maui.Controls.resources.dll => 0x677cd287 => 23
	i32 1743415430, ; 97: ca\Microsoft.Maui.Controls.resources => 0x67ea6886 => 1
	i32 1744735666, ; 98: System.Transactions.Local.dll => 0x67fe8db2 => 119
	i32 1763938596, ; 99: System.Diagnostics.TraceSource.dll => 0x69239124 => 94
	i32 1766324549, ; 100: Xamarin.AndroidX.SwipeRefreshLayout => 0x6947f945 => 76
	i32 1770582343, ; 101: Microsoft.Extensions.Logging.dll => 0x6988f147 => 39
	i32 1780572499, ; 102: Mono.Android.Runtime.dll => 0x6a216153 => 125
	i32 1782862114, ; 103: ms\Microsoft.Maui.Controls.resources => 0x6a445122 => 17
	i32 1788241197, ; 104: Xamarin.AndroidX.Fragment => 0x6a96652d => 64
	i32 1793755602, ; 105: he\Microsoft.Maui.Controls.resources => 0x6aea89d2 => 9
	i32 1808609942, ; 106: Xamarin.AndroidX.Loader => 0x6bcd3296 => 69
	i32 1813058853, ; 107: Xamarin.Kotlin.StdLib.dll => 0x6c111525 => 80
	i32 1813201214, ; 108: Xamarin.Google.Android.Material => 0x6c13413e => 79
	i32 1817235002, ; 109: System.Data.SQLite.dll => 0x6c50ce3a => 53
	i32 1818569960, ; 110: Xamarin.AndroidX.Navigation.UI.dll => 0x6c652ce8 => 73
	i32 1824722060, ; 111: System.Runtime.Serialization.Formatters => 0x6cc30c8c => 113
	i32 1828688058, ; 112: Microsoft.Extensions.Logging.Abstractions.dll => 0x6cff90ba => 40
	i32 1842015223, ; 113: uk/Microsoft.Maui.Controls.resources.dll => 0x6dcaebf7 => 29
	i32 1853025655, ; 114: sv\Microsoft.Maui.Controls.resources => 0x6e72ed77 => 26
	i32 1858542181, ; 115: System.Linq.Expressions => 0x6ec71a65 => 99
	i32 1875935024, ; 116: fr\Microsoft.Maui.Controls.resources => 0x6fd07f30 => 8
	i32 1910275211, ; 117: System.Collections.NonGeneric.dll => 0x71dc7c8b => 84
	i32 1968388702, ; 118: Microsoft.Extensions.Configuration.dll => 0x75533a5e => 35
	i32 2003115576, ; 119: el\Microsoft.Maui.Controls.resources => 0x77651e38 => 5
	i32 2019465201, ; 120: Xamarin.AndroidX.Lifecycle.ViewModel => 0x785e97f1 => 67
	i32 2025202353, ; 121: ar/Microsoft.Maui.Controls.resources.dll => 0x78b622b1 => 0
	i32 2045470958, ; 122: System.Private.Xml => 0x79eb68ee => 108
	i32 2055257422, ; 123: Xamarin.AndroidX.Lifecycle.LiveData.Core.dll => 0x7a80bd4e => 66
	i32 2066184531, ; 124: de\Microsoft.Maui.Controls.resources => 0x7b277953 => 4
	i32 2070888862, ; 125: System.Diagnostics.TraceSource => 0x7b6f419e => 94
	i32 2079903147, ; 126: System.Runtime.dll => 0x7bf8cdab => 114
	i32 2090596640, ; 127: System.Numerics.Vectors => 0x7c9bf920 => 105
	i32 2103459038, ; 128: SQLitePCLRaw.provider.e_sqlite3.dll => 0x7d603cde => 52
	i32 2127167465, ; 129: System.Console => 0x7ec9ffe9 => 90
	i32 2142473426, ; 130: System.Collections.Specialized => 0x7fb38cd2 => 85
	i32 2159891885, ; 131: Microsoft.Maui => 0x80bd55ad => 45
	i32 2169148018, ; 132: hu\Microsoft.Maui.Controls.resources => 0x814a9272 => 12
	i32 2181898931, ; 133: Microsoft.Extensions.Options.dll => 0x820d22b3 => 41
	i32 2192057212, ; 134: Microsoft.Extensions.Logging.Abstractions => 0x82a8237c => 40
	i32 2193016926, ; 135: System.ObjectModel.dll => 0x82b6c85e => 106
	i32 2201107256, ; 136: Xamarin.KotlinX.Coroutines.Core.Jvm.dll => 0x83323b38 => 81
	i32 2201231467, ; 137: System.Net.Http => 0x8334206b => 102
	i32 2207618523, ; 138: it\Microsoft.Maui.Controls.resources => 0x839595db => 14
	i32 2266799131, ; 139: Microsoft.Extensions.Configuration.Abstractions => 0x871c9c1b => 36
	i32 2270573516, ; 140: fr/Microsoft.Maui.Controls.resources.dll => 0x875633cc => 8
	i32 2279755925, ; 141: Xamarin.AndroidX.RecyclerView.dll => 0x87e25095 => 74
	i32 2303942373, ; 142: nb\Microsoft.Maui.Controls.resources => 0x89535ee5 => 18
	i32 2305521784, ; 143: System.Private.CoreLib.dll => 0x896b7878 => 123
	i32 2340441535, ; 144: System.Runtime.InteropServices.RuntimeInformation.dll => 0x8b804dbf => 109
	i32 2353062107, ; 145: System.Net.Primitives => 0x8c40e0db => 103
	i32 2368005991, ; 146: System.Xml.ReaderWriter.dll => 0x8d24e767 => 120
	i32 2371007202, ; 147: Microsoft.Extensions.Configuration => 0x8d52b2e2 => 35
	i32 2395872292, ; 148: id\Microsoft.Maui.Controls.resources => 0x8ece1c24 => 13
	i32 2427813419, ; 149: hi\Microsoft.Maui.Controls.resources => 0x90b57e2b => 10
	i32 2435356389, ; 150: System.Console.dll => 0x912896e5 => 90
	i32 2465273461, ; 151: SQLitePCLRaw.batteries_v2.dll => 0x92f11675 => 49
	i32 2471841756, ; 152: netstandard.dll => 0x93554fdc => 122
	i32 2475788418, ; 153: Java.Interop.dll => 0x93918882 => 124
	i32 2480646305, ; 154: Microsoft.Maui.Controls => 0x93dba8a1 => 43
	i32 2550873716, ; 155: hr\Microsoft.Maui.Controls.resources => 0x980b3e74 => 11
	i32 2585851418, ; 156: System.Data.SQLite => 0x9a20f61a => 53
	i32 2593496499, ; 157: pl\Microsoft.Maui.Controls.resources => 0x9a959db3 => 20
	i32 2605712449, ; 158: Xamarin.KotlinX.Coroutines.Core.Jvm => 0x9b500441 => 81
	i32 2617129537, ; 159: System.Private.Xml.dll => 0x9bfe3a41 => 108
	i32 2620871830, ; 160: Xamarin.AndroidX.CursorAdapter.dll => 0x9c375496 => 61
	i32 2626831493, ; 161: ja\Microsoft.Maui.Controls.resources => 0x9c924485 => 15
	i32 2663698177, ; 162: System.Runtime.Loader => 0x9ec4cf01 => 111
	i32 2665622720, ; 163: System.Drawing.Primitives => 0x9ee22cc0 => 95
	i32 2676780864, ; 164: System.Data.Common.dll => 0x9f8c6f40 => 91
	i32 2724373263, ; 165: System.Runtime.Numerics.dll => 0xa262a30f => 112
	i32 2732626843, ; 166: Xamarin.AndroidX.Activity => 0xa2e0939b => 54
	i32 2737747696, ; 167: Xamarin.AndroidX.AppCompat.AppCompatResources.dll => 0xa32eb6f0 => 56
	i32 2752995522, ; 168: pt-BR\Microsoft.Maui.Controls.resources => 0xa41760c2 => 21
	i32 2758225723, ; 169: Microsoft.Maui.Controls.Xaml => 0xa4672f3b => 44
	i32 2764765095, ; 170: Microsoft.Maui.dll => 0xa4caf7a7 => 45
	i32 2778768386, ; 171: Xamarin.AndroidX.ViewPager.dll => 0xa5a0a402 => 77
	i32 2785988530, ; 172: th\Microsoft.Maui.Controls.resources => 0xa60ecfb2 => 27
	i32 2801831435, ; 173: Microsoft.Maui.Graphics => 0xa7008e0b => 47
	i32 2806116107, ; 174: es/Microsoft.Maui.Controls.resources.dll => 0xa741ef0b => 6
	i32 2810250172, ; 175: Xamarin.AndroidX.CoordinatorLayout.dll => 0xa78103bc => 59
	i32 2831556043, ; 176: nl/Microsoft.Maui.Controls.resources.dll => 0xa8c61dcb => 19
	i32 2853208004, ; 177: Xamarin.AndroidX.ViewPager => 0xaa107fc4 => 77
	i32 2861189240, ; 178: Microsoft.Maui.Essentials => 0xaa8a4878 => 46
	i32 2909740682, ; 179: System.Private.CoreLib => 0xad6f1e8a => 123
	i32 2916838712, ; 180: Xamarin.AndroidX.ViewPager2.dll => 0xaddb6d38 => 78
	i32 2919462931, ; 181: System.Numerics.Vectors.dll => 0xae037813 => 105
	i32 2959614098, ; 182: System.ComponentModel.dll => 0xb0682092 => 89
	i32 2978675010, ; 183: Xamarin.AndroidX.DrawerLayout => 0xb18af942 => 63
	i32 3017953105, ; 184: MauiApp1 => 0xb3e24f51 => 82
	i32 3038032645, ; 185: _Microsoft.Android.Resource.Designer.dll => 0xb514b305 => 34
	i32 3057625584, ; 186: Xamarin.AndroidX.Navigation.Common => 0xb63fa9f0 => 70
	i32 3059408633, ; 187: Mono.Android.Runtime => 0xb65adef9 => 125
	i32 3059793426, ; 188: System.ComponentModel.Primitives => 0xb660be12 => 87
	i32 3077302341, ; 189: hu/Microsoft.Maui.Controls.resources.dll => 0xb76be845 => 12
	i32 3178803400, ; 190: Xamarin.AndroidX.Navigation.Fragment.dll => 0xbd78b0c8 => 71
	i32 3220365878, ; 191: System.Threading => 0xbff2e236 => 118
	i32 3258312781, ; 192: Xamarin.AndroidX.CardView => 0xc235e84d => 57
	i32 3286872994, ; 193: SQLite-net.dll => 0xc3e9b3a2 => 48
	i32 3305363605, ; 194: fi\Microsoft.Maui.Controls.resources => 0xc503d895 => 7
	i32 3316684772, ; 195: System.Net.Requests.dll => 0xc5b097e4 => 104
	i32 3317135071, ; 196: Xamarin.AndroidX.CustomView.dll => 0xc5b776df => 62
	i32 3346324047, ; 197: Xamarin.AndroidX.Navigation.Runtime => 0xc774da4f => 72
	i32 3357674450, ; 198: ru\Microsoft.Maui.Controls.resources => 0xc8220bd2 => 24
	i32 3360279109, ; 199: SQLitePCLRaw.core => 0xc849ca45 => 50
	i32 3362522851, ; 200: Xamarin.AndroidX.Core => 0xc86c06e3 => 60
	i32 3366347497, ; 201: Java.Interop => 0xc8a662e9 => 124
	i32 3374999561, ; 202: Xamarin.AndroidX.RecyclerView => 0xc92a6809 => 74
	i32 3381016424, ; 203: da\Microsoft.Maui.Controls.resources => 0xc9863768 => 3
	i32 3428513518, ; 204: Microsoft.Extensions.DependencyInjection.dll => 0xcc5af6ee => 37
	i32 3430777524, ; 205: netstandard => 0xcc7d82b4 => 122
	i32 3463511458, ; 206: hr/Microsoft.Maui.Controls.resources.dll => 0xce70fda2 => 11
	i32 3471940407, ; 207: System.ComponentModel.TypeConverter.dll => 0xcef19b37 => 88
	i32 3476120550, ; 208: Mono.Android => 0xcf3163e6 => 126
	i32 3479583265, ; 209: ru/Microsoft.Maui.Controls.resources.dll => 0xcf663a21 => 24
	i32 3484440000, ; 210: ro\Microsoft.Maui.Controls.resources => 0xcfb055c0 => 23
	i32 3580758918, ; 211: zh-HK\Microsoft.Maui.Controls.resources => 0xd56e0b86 => 31
	i32 3608519521, ; 212: System.Linq.dll => 0xd715a361 => 100
	i32 3624195450, ; 213: System.Runtime.InteropServices.RuntimeInformation => 0xd804d57a => 109
	i32 3641597786, ; 214: Xamarin.AndroidX.Lifecycle.LiveData.Core => 0xd90e5f5a => 66
	i32 3643446276, ; 215: tr\Microsoft.Maui.Controls.resources => 0xd92a9404 => 28
	i32 3643854240, ; 216: Xamarin.AndroidX.Navigation.Fragment => 0xd930cda0 => 71
	i32 3657292374, ; 217: Microsoft.Extensions.Configuration.Abstractions.dll => 0xd9fdda56 => 36
	i32 3672681054, ; 218: Mono.Android.dll => 0xdae8aa5e => 126
	i32 3697841164, ; 219: zh-Hant/Microsoft.Maui.Controls.resources.dll => 0xdc68940c => 33
	i32 3724971120, ; 220: Xamarin.AndroidX.Navigation.Common.dll => 0xde068c70 => 70
	i32 3748608112, ; 221: System.Diagnostics.DiagnosticSource => 0xdf6f3870 => 92
	i32 3754567612, ; 222: SQLitePCLRaw.provider.e_sqlite3 => 0xdfca27bc => 52
	i32 3786282454, ; 223: Xamarin.AndroidX.Collection => 0xe1ae15d6 => 58
	i32 3792276235, ; 224: System.Collections.NonGeneric => 0xe2098b0b => 84
	i32 3802395368, ; 225: System.Collections.Specialized.dll => 0xe2a3f2e8 => 85
	i32 3823082795, ; 226: System.Security.Cryptography.dll => 0xe3df9d2b => 115
	i32 3841636137, ; 227: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 0xe4fab729 => 38
	i32 3849253459, ; 228: System.Runtime.InteropServices.dll => 0xe56ef253 => 110
	i32 3876362041, ; 229: SQLite-net => 0xe70c9739 => 48
	i32 3889960447, ; 230: zh-Hans/Microsoft.Maui.Controls.resources.dll => 0xe7dc15ff => 32
	i32 3896106733, ; 231: System.Collections.Concurrent.dll => 0xe839deed => 83
	i32 3896760992, ; 232: Xamarin.AndroidX.Core.dll => 0xe843daa0 => 60
	i32 3928044579, ; 233: System.Xml.ReaderWriter => 0xea213423 => 120
	i32 3931092270, ; 234: Xamarin.AndroidX.Navigation.UI => 0xea4fb52e => 73
	i32 3955647286, ; 235: Xamarin.AndroidX.AppCompat.dll => 0xebc66336 => 55
	i32 3980434154, ; 236: th/Microsoft.Maui.Controls.resources.dll => 0xed409aea => 27
	i32 3987592930, ; 237: he/Microsoft.Maui.Controls.resources.dll => 0xedadd6e2 => 9
	i32 4003436829, ; 238: System.Diagnostics.Process.dll => 0xee9f991d => 93
	i32 4025784931, ; 239: System.Memory => 0xeff49a63 => 101
	i32 4046471985, ; 240: Microsoft.Maui.Controls.Xaml.dll => 0xf1304331 => 44
	i32 4073602200, ; 241: System.Threading.dll => 0xf2ce3c98 => 118
	i32 4094352644, ; 242: Microsoft.Maui.Essentials.dll => 0xf40add04 => 46
	i32 4099507663, ; 243: System.Drawing.dll => 0xf45985cf => 96
	i32 4100113165, ; 244: System.Private.Uri => 0xf462c30d => 107
	i32 4102112229, ; 245: pt/Microsoft.Maui.Controls.resources.dll => 0xf48143e5 => 22
	i32 4125707920, ; 246: ms/Microsoft.Maui.Controls.resources.dll => 0xf5e94e90 => 17
	i32 4126470640, ; 247: Microsoft.Extensions.DependencyInjection => 0xf5f4f1f0 => 37
	i32 4150914736, ; 248: uk\Microsoft.Maui.Controls.resources => 0xf769eeb0 => 29
	i32 4182413190, ; 249: Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll => 0xf94a8f86 => 68
	i32 4213026141, ; 250: System.Diagnostics.DiagnosticSource.dll => 0xfb1dad5d => 92
	i32 4271975918, ; 251: Microsoft.Maui.Controls.dll => 0xfea12dee => 43
	i32 4274976490, ; 252: System.Runtime.Numerics => 0xfecef6ea => 112
	i32 4292120959 ; 253: Xamarin.AndroidX.Lifecycle.ViewModelSavedState => 0xffd4917f => 68
], align 4

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [254 x i32] [
	i32 117, ; 0
	i32 33, ; 1
	i32 47, ; 2
	i32 110, ; 3
	i32 58, ; 4
	i32 76, ; 5
	i32 30, ; 6
	i32 31, ; 7
	i32 89, ; 8
	i32 2, ; 9
	i32 30, ; 10
	i32 54, ; 11
	i32 15, ; 12
	i32 65, ; 13
	i32 51, ; 14
	i32 14, ; 15
	i32 119, ; 16
	i32 117, ; 17
	i32 101, ; 18
	i32 34, ; 19
	i32 26, ; 20
	i32 86, ; 21
	i32 64, ; 22
	i32 121, ; 23
	i32 106, ; 24
	i32 13, ; 25
	i32 7, ; 26
	i32 42, ; 27
	i32 39, ; 28
	i32 21, ; 29
	i32 62, ; 30
	i32 19, ; 31
	i32 83, ; 32
	i32 1, ; 33
	i32 16, ; 34
	i32 4, ; 35
	i32 82, ; 36
	i32 111, ; 37
	i32 49, ; 38
	i32 104, ; 39
	i32 98, ; 40
	i32 25, ; 41
	i32 41, ; 42
	i32 91, ; 43
	i32 107, ; 44
	i32 97, ; 45
	i32 87, ; 46
	i32 28, ; 47
	i32 65, ; 48
	i32 86, ; 49
	i32 75, ; 50
	i32 96, ; 51
	i32 38, ; 52
	i32 3, ; 53
	i32 55, ; 54
	i32 95, ; 55
	i32 99, ; 56
	i32 67, ; 57
	i32 88, ; 58
	i32 80, ; 59
	i32 121, ; 60
	i32 16, ; 61
	i32 22, ; 62
	i32 72, ; 63
	i32 20, ; 64
	i32 93, ; 65
	i32 18, ; 66
	i32 2, ; 67
	i32 50, ; 68
	i32 63, ; 69
	i32 100, ; 70
	i32 32, ; 71
	i32 75, ; 72
	i32 59, ; 73
	i32 113, ; 74
	i32 0, ; 75
	i32 6, ; 76
	i32 98, ; 77
	i32 56, ; 78
	i32 42, ; 79
	i32 97, ; 80
	i32 10, ; 81
	i32 5, ; 82
	i32 116, ; 83
	i32 25, ; 84
	i32 69, ; 85
	i32 78, ; 86
	i32 61, ; 87
	i32 102, ; 88
	i32 116, ; 89
	i32 114, ; 90
	i32 79, ; 91
	i32 103, ; 92
	i32 115, ; 93
	i32 51, ; 94
	i32 57, ; 95
	i32 23, ; 96
	i32 1, ; 97
	i32 119, ; 98
	i32 94, ; 99
	i32 76, ; 100
	i32 39, ; 101
	i32 125, ; 102
	i32 17, ; 103
	i32 64, ; 104
	i32 9, ; 105
	i32 69, ; 106
	i32 80, ; 107
	i32 79, ; 108
	i32 53, ; 109
	i32 73, ; 110
	i32 113, ; 111
	i32 40, ; 112
	i32 29, ; 113
	i32 26, ; 114
	i32 99, ; 115
	i32 8, ; 116
	i32 84, ; 117
	i32 35, ; 118
	i32 5, ; 119
	i32 67, ; 120
	i32 0, ; 121
	i32 108, ; 122
	i32 66, ; 123
	i32 4, ; 124
	i32 94, ; 125
	i32 114, ; 126
	i32 105, ; 127
	i32 52, ; 128
	i32 90, ; 129
	i32 85, ; 130
	i32 45, ; 131
	i32 12, ; 132
	i32 41, ; 133
	i32 40, ; 134
	i32 106, ; 135
	i32 81, ; 136
	i32 102, ; 137
	i32 14, ; 138
	i32 36, ; 139
	i32 8, ; 140
	i32 74, ; 141
	i32 18, ; 142
	i32 123, ; 143
	i32 109, ; 144
	i32 103, ; 145
	i32 120, ; 146
	i32 35, ; 147
	i32 13, ; 148
	i32 10, ; 149
	i32 90, ; 150
	i32 49, ; 151
	i32 122, ; 152
	i32 124, ; 153
	i32 43, ; 154
	i32 11, ; 155
	i32 53, ; 156
	i32 20, ; 157
	i32 81, ; 158
	i32 108, ; 159
	i32 61, ; 160
	i32 15, ; 161
	i32 111, ; 162
	i32 95, ; 163
	i32 91, ; 164
	i32 112, ; 165
	i32 54, ; 166
	i32 56, ; 167
	i32 21, ; 168
	i32 44, ; 169
	i32 45, ; 170
	i32 77, ; 171
	i32 27, ; 172
	i32 47, ; 173
	i32 6, ; 174
	i32 59, ; 175
	i32 19, ; 176
	i32 77, ; 177
	i32 46, ; 178
	i32 123, ; 179
	i32 78, ; 180
	i32 105, ; 181
	i32 89, ; 182
	i32 63, ; 183
	i32 82, ; 184
	i32 34, ; 185
	i32 70, ; 186
	i32 125, ; 187
	i32 87, ; 188
	i32 12, ; 189
	i32 71, ; 190
	i32 118, ; 191
	i32 57, ; 192
	i32 48, ; 193
	i32 7, ; 194
	i32 104, ; 195
	i32 62, ; 196
	i32 72, ; 197
	i32 24, ; 198
	i32 50, ; 199
	i32 60, ; 200
	i32 124, ; 201
	i32 74, ; 202
	i32 3, ; 203
	i32 37, ; 204
	i32 122, ; 205
	i32 11, ; 206
	i32 88, ; 207
	i32 126, ; 208
	i32 24, ; 209
	i32 23, ; 210
	i32 31, ; 211
	i32 100, ; 212
	i32 109, ; 213
	i32 66, ; 214
	i32 28, ; 215
	i32 71, ; 216
	i32 36, ; 217
	i32 126, ; 218
	i32 33, ; 219
	i32 70, ; 220
	i32 92, ; 221
	i32 52, ; 222
	i32 58, ; 223
	i32 84, ; 224
	i32 85, ; 225
	i32 115, ; 226
	i32 38, ; 227
	i32 110, ; 228
	i32 48, ; 229
	i32 32, ; 230
	i32 83, ; 231
	i32 60, ; 232
	i32 120, ; 233
	i32 73, ; 234
	i32 55, ; 235
	i32 27, ; 236
	i32 9, ; 237
	i32 93, ; 238
	i32 101, ; 239
	i32 44, ; 240
	i32 118, ; 241
	i32 46, ; 242
	i32 96, ; 243
	i32 107, ; 244
	i32 22, ; 245
	i32 17, ; 246
	i32 37, ; 247
	i32 29, ; 248
	i32 68, ; 249
	i32 92, ; 250
	i32 43, ; 251
	i32 112, ; 252
	i32 68 ; 253
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 4

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 4

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 0, ; id 0x0; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 4

; Functions

; Function attributes: "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" nofree norecurse nosync nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.str.0)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 4, !tbaa !3
	ret void
}

; Strings
@.str.0 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

;MarshalMethodName
@.MarshalMethodName.0_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: "no-trapping-math"="true" noreturn nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" nofree norecurse nosync nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { "no-trapping-math"="true" noreturn nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+d32,+dsp,+fp64,+neon,+vfp2,+vfp2sp,+vfp3,+vfp3d16,+vfp3d16sp,+vfp3sp,-aes,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-sha2,-thumb-mode,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }

; Metadata
!llvm.module.flags = !{!0, !1, !7}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!"Xamarin.Android remotes/origin/release/8.0.4xx @ 82d8938cf80f6d5fa6c28529ddfbdb753d805ab4"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"min_enum_size", i32 4}
