/*
    Real-time subtitle translation for PotPlayer using OpenAI-compatible AI APIs
    (OpenAI, LM Studio, Ollama, Gemini, etc.)
*/

// Plugin Information Functions
string GetTitle() {
    return "{$CP949=AI 번역$}"
         + "{$CP950=AI 翻譯$}"
         + "{$CP936=AI 翻译$}"
         + "{$CP0=AI Translator$}";
}

// The version number will be replaced during the installation process
string GetVersion() {
    return "1.9.2";
}

string GetDesc() {
    return "Real-time subtitle translation using any OpenAI-compatible AI service.";
}

string GetLoginTitle() {
    return "{$CP949=AI 모델 및 API 키 구성$}"
         + "{$CP950=AI 模型與 API 金鑰配置$}"
         + "{$CP936=AI 模型与 API 密钥配置$}"
         + "{$CP0=AI Model + API URL and API Key Configuration$}";
}

string GetLoginDesc() {
    return "{$CP949=모델 이름, API 주소, 선택적 nullkey 및 지연(ms)를 입력하십시오 (예: your-model|https://api.openai.com/v1/chat/completions|nullkey|500).$}"
         + "{$CP949=\n\n설치 프로그램에서 미리 구성한 값이 있다면 PotPlayer 패널에서 다시 설정하기 전까지 해당 값을 사용하며, 패널에서 설정하면 해당 설정이 항상 우선 적용됩니다.$}"
         + "{$CP949=\n\n선택적으로 cache=auto 또는 cache=off 를 추가하여 문맥 캐시 모드를 제어할 수 있으며, auto 는 지원되지 않을 경우 chat 방식으로 자동 전환됩니다.$}"
         + "{$CP949=\n\n지원 API에서 thinking=auto/enabled/disabled 로 사고 모드를 제어하고, context=N 으로 최근 문맥 쌍 수를 제한할 수 있습니다 (0 = 문맥 없음).$}"
         + "{$CP950=請輸入模型名稱、API 地址、可選的 nullkey 與延遲毫秒（例如: your-model|https://api.openai.com/v1/chat/completions|nullkey|500）。$}"
         + "{$CP950=\n\n如果安裝包已寫入預設配置，在 PotPlayer 面板中未重新設定之前會沿用這些配置；一旦在面板中調整，將始終以面板設定為準。$}"
         + "{$CP950=\n\n可選加上 cache=auto 或 cache=off 以控制上下文快取模式，auto 會在不支援時自動回退至 chat。$}"
         + "{$CP950=\n\n支援的服務商可追加 thinking=auto/enabled/disabled 控制思考；可追加 context=N 限制最多攜帶 N 對歷史上下文（N=0 表示不帶歷史）。$}"
         + "{$CP936=请输入模型名称（可留空：留空则请求不带 model 字段，由服务端选用当前已加载的模型，如 LM Studio/Ollama）、API 地址、API 密钥（本地服务可留空或填 nullkey）、可选的延迟毫秒（例如: deepseek-chat|https://api.deepseek.com/v1/chat/completions|sk-xxx）。$}"
         + "{$CP936=\n\n如果安装包已经写入默认配置，在 PotPlayer 面板中没有重新设置之前会继续使用这些配置；一旦在面板中修改，将始终以面板设置为准。$}"
         + "{$CP936=\n\n可选追加 cache=auto 或 cache=off 用于控制上下文缓存模式，auto 在不支持时会自动回退到 chat。$}"
         + "{$CP936=\n\nOpenAI 官方 API 还可追加 retention=24h（或 cache24h）延长提示词缓存保留；Gemini 官方 API 可追加 gcache=cachedContents/... 复用显式缓存。$}"
         + "{$CP936=\n\n支持的服务商可追加 thinking=auto/enabled/disabled 控制思考；可追加 context=N 限制最多携带 N 对历史上下文（N=0 表示不带历史）。$}"
         + "{$CP0=Please enter the model name (leave empty to let the server use its currently loaded model), the API URL, the API key (leave empty or 'nullkey' for local servers), and optional delay in ms (e.g., deepseek-chat|https://api.deepseek.com/v1/chat/completions|sk-xxx).$}"
         + "{$CP0=\n\nInstaller defaults will remain in effect until you update the settings in PotPlayer's panel, and any panel changes will always take priority.$}"
         + "{$CP0=\n\nOptionally append cache=auto or cache=off to control context caching. Auto falls back to chat when caching is unsupported.$}"
         + "{$CP0=\n\nFor OpenAI official API you can also append retention=24h (or cache24h) to extend prompt cache retention. For Gemini official API you can append gcache=cachedContents/... to reuse an explicit cache.$}"
         + "{$CP0=\n\nFor compatible providers, append thinking=auto/enabled/disabled to control thinking. Append context=N to cap history context pairs (N=0 sends no history).$}";
}

string GetUserText() {
    return "{$CP949=모델 이름|API 주소|nullkey|지연(ms)|캐시 모드|캐시 보존|Gemini 캐시|문맥 수|사고 모드 (현재: " + AIT_selected_model + " | " + AIT_apiUrl + " | " + AIT_delay_ms + " | " + AIT_context_cache_mode + " | " + AIT_prompt_cache_retention + " | " + AIT_gemini_cached_content + " | " + AIT_context_subtitle_count + " | " + AIT_thinking_mode + ")$}"
         + "{$CP950=模型名稱|API 地址|nullkey|延遲ms|快取模式|快取保留|Gemini 快取|上下文字數|思考模式 (目前: " + AIT_selected_model + " | " + AIT_apiUrl + " | " + AIT_delay_ms + " | " + AIT_context_cache_mode + " | " + AIT_prompt_cache_retention + " | " + AIT_gemini_cached_content + " | " + AIT_context_subtitle_count + " | " + AIT_thinking_mode + ")$}"
         + "{$CP936=模型名称|API 地址|nullkey|延迟ms|缓存模式|缓存保留|Gemini 缓存|上下文条数|思考模式 (目前: " + AIT_selected_model + " | " + AIT_apiUrl + " | " + AIT_delay_ms + " | " + AIT_context_cache_mode + " | " + AIT_prompt_cache_retention + " | " + AIT_gemini_cached_content + " | " + AIT_context_subtitle_count + " | " + AIT_thinking_mode + ")$}"
         + "{$CP0=Model Name|API URL|nullkey|Delay ms|Cache mode|Retention|Gemini cached_content|Context count|Thinking (Current: " + AIT_selected_model + " | " + AIT_apiUrl + " | " + AIT_delay_ms + " | " + AIT_context_cache_mode + " | " + AIT_prompt_cache_retention + " | " + AIT_gemini_cached_content + " | " + AIT_context_subtitle_count + " | " + AIT_thinking_mode + ")$}";
}

string GetPasswordText() {
    return "{$CP949=API 키:$}"
         + "{$CP950=API 金鑰:$}"
         + "{$CP936=API 密钥:$}"
         + "{$CP0=API Key:$}";
}

// Global Variables
// Pre-configured values (auto-filled by installer)
// 预置默认值：不预设任何服务商，全部留空。首次使用在 PotPlayer「账户信息」面板配置一次，
// 配置会持久化，之后每次选中插件都直接生效。字段规则：
//   模型留空 = 请求不带 model 字段，由服务端选用当前已加载的模型（LM Studio/Ollama 等）
//   密钥留空或 nullkey = 不发送 Authorization 头（本地服务无需鉴权）
string AIT_pre_api_key = ""; // will be replaced during installation
string AIT_pre_selected_model = ""; // will be replaced during installation
string AIT_pre_apiUrl = ""; // will be replaced during installation
string AIT_pre_delay_ms = "0"; // will be replaced during installation
string AIT_pre_context_token_budget = "2000"; // approx. tokens reserved for context (0 = auto)
// 上下文条数上限（按“源文+译文”一对计算）：留空 = 不额外限制；0 = 不带历史上下文；N = 最多 N 对
// 与 token 预算同时生效，两个条件都满足才加入上下文
string AIT_pre_context_subtitle_count = "";
string AIT_pre_context_cache_mode = "off"; // auto | off
string AIT_pre_prompt_cache_retention = ""; // ""(default), in_memory, 24h (OpenAI official only)
string AIT_pre_gemini_cached_content = ""; // optional cachedContents/... name for Gemini OpenAI-compatible endpoint
string AIT_pre_thinking_mode = "auto"; // auto (provider default) | enabled | disabled
string AIT_pre_api_temperature = "0.3"; // 采样温度；翻译不需要创造性，低温更稳更快；留空则用服务端默认

// Context-specific identifiers to prevent collisions with other subtitle translator scripts.
const string AIT_CTX_TRANSLATION_FAILURE_WARNING_PREFIX = "[翻译失败] ";
const int AIT_MODEL_TOKEN_LIMIT = 4096;
const int AIT_MAX_TRANSLATION_ATTEMPTS = 2; // 首次请求 + 最多 1 次重试

string AIT_api_key = AIT_pre_api_key;
string AIT_selected_model = AIT_pre_selected_model; // Default model
string AIT_apiUrl = AIT_pre_apiUrl; // Default API URL
string AIT_delay_ms = AIT_pre_delay_ms; // Request delay in ms
string AIT_context_token_budget = AIT_pre_context_token_budget; // Approximate token budget for context
string AIT_context_subtitle_count = AIT_pre_context_subtitle_count; // "" no cap | "0" no context | N pairs
string AIT_context_cache_mode = AIT_pre_context_cache_mode; // auto | off
string AIT_prompt_cache_retention = AIT_pre_prompt_cache_retention; // "" | in_memory | 24h
string AIT_gemini_cached_content = AIT_pre_gemini_cached_content; // cachedContents/... (optional)
string AIT_thinking_mode = AIT_pre_thinking_mode; // auto | enabled | disabled
string AIT_api_temperature = AIT_pre_api_temperature;
string AIT_UserAgent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64)";
// 目标语言的成人字幕语域锚点词表（顿号分隔）。标记之间留空 = 仅用泛化选词规则。
// 作用域锁定：只对源文本身露骨的句子生效，医疗/非性语境保持正常术语。
// 词面不写死在代码里，由用户从 explicit_vocab_hint.txt 注入（替换两个标记之间的内容）。
string AIT_explicit_vocab_hint = "小穴、肉棒、口交、做爱、后庭、淫水、潮吹、内射、高潮、骚、奶子、奶头、舔、插入、抽插、骑乘、后入、发情、淫叫、勃起";
array<string> AIT_subtitleHistory;  // Global subtitle history (源文)
array<string> AIT_translationHistory; // 与 subtitleHistory 一一对应的译文历史（上下文以 user/assistant 消息对注入）
array<string> AIT_translationCacheKeys;
array<string> AIT_translationCacheVals;
int AIT_translationCacheLimit = 1024;
// 字幕预过滤规则（AI Translator-subtitle-filter.txt，按行读取，每次翻译重新加载）
array<string> AIT_remove_substrings;
array<string> AIT_remove_exact_subtitles;
array<string> AIT_remove_whole_words;
array<string> AIT_remove_regexes;
const string AIT_FILTERED_SUBTITLE_BLANK = "\u200B";
string AIT_lastDstLang = ""; // 目标语言变化时清空历史，避免跨语言上下文干扰
bool AIT_context_cache_disabled_for_session = false;
string AIT_context_cache_disable_key = "";
bool AIT_temperature_disabled_for_session = false;
// API 预检状态：同一配置只检查一次 /models；失败后冷却若干条字幕再重试，
// 避免服务没启动时每条字幕都卡在一次 HTTP 超时上。
string AIT_preflight_key = "";
bool AIT_preflight_passed = false;
int AIT_preflight_cooldown_remaining = 0;
string AIT_preflight_last_error = "";
const int AIT_PREFLIGHT_RETRY_LINES = 5;

// Helper functions to load configuration while respecting installer defaults
string BuildConfigSentinel(const string &in key) {
    return "#__POTPLAYER_CFG_UNSET__#" + key + "#__";
}

string LoadInstallerConfig(const string &in key, const string &in installerValue, const string &in fallbackKey = "") {
    string sentinel = BuildConfigSentinel(key);
    string storedValue = HostLoadString(key, sentinel);
    if (storedValue == sentinel && fallbackKey != "") {
        string fallbackSentinel = BuildConfigSentinel(fallbackKey);
        string fallbackValue = HostLoadString(fallbackKey, fallbackSentinel);
        if (fallbackValue != fallbackSentinel && fallbackValue != "")
            return fallbackValue;
    }
    if (storedValue == sentinel || (storedValue == "" && installerValue != ""))
        return installerValue;
    return storedValue;
}

void EnsureConfigDefault(const string &in key, const string &in value) {
    string sentinel = BuildConfigSentinel(key);
    string stored = HostLoadString(key, sentinel);
    if (stored == sentinel || (stored == "" && value != ""))
        HostSaveString(key, value);
}

void EnsureInstallerDefaultsPersisted() {
    EnsureConfigDefault("ai_translator_api_key", AIT_pre_api_key);
    EnsureConfigDefault("ai_translator_selected_model", AIT_pre_selected_model);
    EnsureConfigDefault("ai_translator_apiUrl", AIT_pre_apiUrl);
    EnsureConfigDefault("ai_translator_delay_ms", AIT_pre_delay_ms);
    EnsureConfigDefault("ai_translator_context_token_budget", AIT_pre_context_token_budget);
    EnsureConfigDefault("ai_translator_context_subtitle_count", AIT_pre_context_subtitle_count);
    EnsureConfigDefault("ai_translator_context_cache_mode", AIT_pre_context_cache_mode);
    EnsureConfigDefault("ai_translator_prompt_cache_retention", AIT_pre_prompt_cache_retention);
    EnsureConfigDefault("ai_translator_gemini_cached_content", AIT_pre_gemini_cached_content);
    EnsureConfigDefault("ai_translator_thinking_mode", AIT_pre_thinking_mode);
    EnsureConfigDefault("ai_translator_api_temperature", AIT_pre_api_temperature);
}

void RefreshConfiguration() {
    EnsureInstallerDefaultsPersisted();
    AIT_api_key = LoadInstallerConfig("ai_translator_api_key", AIT_pre_api_key);
    AIT_selected_model = LoadInstallerConfig("ai_translator_selected_model", AIT_pre_selected_model);
    AIT_apiUrl = LoadInstallerConfig("ai_translator_apiUrl", AIT_pre_apiUrl);
    AIT_delay_ms = LoadInstallerConfig("ai_translator_delay_ms", AIT_pre_delay_ms);
    AIT_context_token_budget = LoadInstallerConfig("ai_translator_context_token_budget", AIT_pre_context_token_budget);
    string loadedContextCount = LoadInstallerConfig("ai_translator_context_subtitle_count", AIT_pre_context_subtitle_count).Trim();
    if (loadedContextCount != "" && !IsDigits(loadedContextCount))
        loadedContextCount = "";
    AIT_context_subtitle_count = loadedContextCount;
    AIT_context_cache_mode = NormalizeCacheMode(LoadInstallerConfig("ai_translator_context_cache_mode", AIT_pre_context_cache_mode));
    AIT_prompt_cache_retention = NormalizePromptCacheRetention(LoadInstallerConfig("ai_translator_prompt_cache_retention", AIT_pre_prompt_cache_retention));
    AIT_gemini_cached_content = LoadInstallerConfig("ai_translator_gemini_cached_content", AIT_pre_gemini_cached_content).Trim();
    AIT_thinking_mode = NormalizeThinkingMode(LoadInstallerConfig("ai_translator_thinking_mode", AIT_pre_thinking_mode));
    if (AIT_thinking_mode == "")
        AIT_thinking_mode = "auto";
    AIT_api_temperature = LoadInstallerConfig("ai_translator_api_temperature", AIT_pre_api_temperature);
}

// Supported Language List
array<string> LangTable =
{
    "", // Auto Detect
    "af", // Afrikaans
    "sq", // Albanian
    "am", // Amharic
    "ar", // Arabic
    "hy", // Armenian
    "az", // Azerbaijani
    "eu", // Basque
    "be", // Belarusian
    "bn", // Bengali
    "bs", // Bosnian
    "bg", // Bulgarian
    "ca", // Catalan
    "ceb", // Cebuano
    "ny", // Chichewa
    "zh-CN", // Chinese (Simplified)
    "zh-TW", // Chinese (Traditional)
    "co", // Corsican
    "hr", // Croatian
    "cs", // Czech
    "da", // Danish
    "nl", // Dutch
    "en", // English
    "eo", // Esperanto
    "et", // Estonian
    "tl", // Filipino
    "fi", // Finnish
    "fr", // French
    "fy", // Frisian
    "gl", // Galician
    "ka", // Georgian
    "de", // German
    "el", // Greek
    "gu", // Gujarati
    "ht", // Haitian Creole
    "ha", // Hausa
    "haw", // Hawaiian
    "he", // Hebrew
    "hi", // Hindi
    "hmn", // Hmong
    "hu", // Hungarian
    "is", // Icelandic
    "ig", // Igbo
    "id", // Indonesian
    "ga", // Irish
    "it", // Italian
    "ja", // Japanese
    "jw", // Javanese
    "kn", // Kannada
    "kk", // Kazakh
    "km", // Khmer
    "ko", // Korean
    "ku", // Kurdish (Kurmanji)
    "ky", // Kyrgyz
    "lo", // Lao
    "la", // Latin
    "lv", // Latvian
    "lt", // Lithuanian
    "lb", // Luxembourgish
    "mk", // Macedonian
    "ms", // Malay
    "mg", // Malagasy
    "ml", // Malayalam
    "mt", // Maltese
    "mi", // Maori
    "mr", // Marathi
    "mn", // Mongolian
    "my", // Myanmar (Burmese)
    "ne", // Nepali
    "no", // Norwegian
    "ps", // Pashto
    "fa", // Persian
    "pl", // Polish
    "pt", // Portuguese
    "pa", // Punjabi
    "ro", // Romanian
    "ru", // Russian
    "sm", // Samoan
    "gd", // Scots Gaelic
    "sr", // Serbian
    "st", // Sesotho
    "sn", // Shona
    "sd", // Sindhi
    "si", // Sinhala
    "sk", // Slovak
    "sl", // Slovenian
    "so", // Somali
    "es", // Spanish
    "su", // Sundanese
    "sw", // Swahili
    "sv", // Swedish
    "tg", // Tajik
    "ta", // Tamil
    "te", // Telugu
    "th", // Thai
    "tr", // Turkish
    "uk", // Ukrainian
    "ur", // Urdu
    "uz", // Uzbek
    "vi", // Vietnamese
    "cy", // Welsh
    "xh", // Xhosa
    "yi", // Yiddish
    "yo", // Yoruba
    "zu"  // Zulu
};

array<string> GetSrcLangs() {
    array<string> ret = LangTable;
    return ret;
}

array<string> GetDstLangs() {
    array<string> ret = LangTable;
    return ret;
}

bool IsDigits(const string &in s) {
    if (s.length() == 0)
        return false;
    for (uint i = 0; i < s.length(); i++) {
        uint8 c = s[i];
        if (c < 48 || c > 57)
            return false;
    }
    return true;
}

int ParseInt(const string &in s) {
    int v = 0;
    for (uint i = 0; i < s.length(); i++) {
        uint8 c = s[i];
        if (c < 48 || c > 57)
            return 0;
        v = v * 10 + (c - 48);
    }
    return v;
}

string BuildAuthHeaders(const string &in key) {
    string trimmedKey = key.Trim();
    string lowerKey = string(trimmedKey).MakeLower();
    string headers = "Content-Type: application/json";
    if (trimmedKey != "" && lowerKey != "nullkey")
        headers = "Authorization: Bearer " + trimmedKey + "\n" + headers;
    return headers;
}

void ResetTranslationRuntimeState() {
    AIT_subtitleHistory.resize(0);
    AIT_translationHistory.resize(0);
    AIT_lastDstLang = "";
    AIT_context_cache_disabled_for_session = false;
    AIT_context_cache_disable_key = "";
    AIT_temperature_disabled_for_session = false;
    AIT_preflight_key = "";
    AIT_preflight_passed = false;
    AIT_preflight_cooldown_remaining = 0;
    AIT_preflight_last_error = "";
    AIT_translationCacheKeys.resize(0);
    AIT_translationCacheVals.resize(0);
}

// ServerLogin 各成功分支的共同收尾：写入全局配置并持久化
string PersistLoginSuccess(const string &in userModel, const string &in storedApiKey,
                           const string &in apiUrlLocal, const string &in normalizedCacheMode,
                           const string &in retentionToken, const string &in geminiCacheToken,
                           const string &in thinkingModeToken, const string &in successMsg) {
    AIT_selected_model = userModel;
    AIT_api_key = storedApiKey;
    AIT_apiUrl = apiUrlLocal;
    AIT_thinking_mode = thinkingModeToken;
    HostSaveString("ai_translator_api_key", AIT_api_key);
    HostSaveString("ai_translator_selected_model", AIT_selected_model);
    HostSaveString("ai_translator_apiUrl", apiUrlLocal);
    HostSaveString("ai_translator_delay_ms", AIT_delay_ms);
    HostSaveString("ai_translator_context_subtitle_count", AIT_context_subtitle_count);
    AIT_context_cache_mode = normalizedCacheMode;
    HostSaveString("ai_translator_context_cache_mode", AIT_context_cache_mode);
    AIT_prompt_cache_retention = retentionToken;
    HostSaveString("ai_translator_prompt_cache_retention", AIT_prompt_cache_retention);
    AIT_gemini_cached_content = geminiCacheToken;
    HostSaveString("ai_translator_gemini_cached_content", AIT_gemini_cached_content);
    HostSaveString("ai_translator_thinking_mode", AIT_thinking_mode);
    HostSaveString("ai_translator_api_temperature", AIT_api_temperature);
    ResetTranslationRuntimeState();
    return successMsg;
}

bool IsTemperatureUnsupportedError(const string &in errorMessage) {
    string lower = ToLower(errorMessage);
    if (lower.find("temperature") == -1)
        return false;
    return lower.find("unsupported") != -1
        || lower.find("not support") != -1
        || lower.find("doesn't support") != -1
        || lower.find("does not support") != -1
        || lower.find("unrecognized") != -1
        || lower.find("unknown") != -1
        || lower.find("invalid") != -1;
}

bool IsFatalApiError(const string &in errorMessage, const string &in errorCode, const string &in errorType) {
    string code = ToLower(errorCode.Trim());
    string type = ToLower(errorType.Trim());
    if (code == "invalid_api_key" || code == "authentication_error" || code == "model_not_found"
        || code == "invalid_model" || code == "invalid_request_error"
        || type == "invalid_api_key" || type == "authentication_error" || type == "invalid_request_error")
        return true;
    string lower = ToLower(errorMessage);
    if (lower.find("invalid api key") != -1 || lower.find("incorrect api key") != -1
        || lower.find("api key not valid") != -1 || lower.find("unauthorized") != -1
        || lower.find("authentication failed") != -1 || lower.find("model not found") != -1
        || lower.find("model_not_found") != -1 || lower.find("does not exist") != -1
        || lower.find("insufficient quota") != -1 || lower.find("insufficient balance") != -1)
        return true;
    return false;
}

// 发送一次最小测试请求；遇到不支持 temperature 的模型时自动去掉该字段再试一次
bool TestChatEndpoint(const string &in apiUrl, const string &in userModel,
                      const string &in headers, const string &in promptCacheRetention,
                      const string &in geminiCachedContent, const string &in thinkingMode,
                      string &out failureReason) {
    failureReason = "";
    bool isOfficial = IsOpenAIOfficialApiUrl(apiUrl);
    bool isGemini = IsGeminiApiUrl(apiUrl);
    string testPromptCacheKey = BuildPromptCacheKey(userModel, "verify", "verify");
    bool includeTemperature = true;
    for (int attempt = 0; attempt < 2; attempt++) {
        string testRequestData = BuildChatPayload(
            userModel,
            "You are a test assistant.",
            "Hello",
            isOfficial,
            testPromptCacheKey,
            promptCacheRetention,
            isGemini,
            geminiCachedContent,
            "",
            includeTemperature,
            thinkingMode
        );
        string testResponse = HostUrlGetString(apiUrl, AIT_UserAgent, headers, testRequestData);
        if (testResponse == "") {
            failureReason = "No response from server when sending test message.";
            return false;
        }
        JsonReader testReader;
        JsonValue testRoot;
        if (!testReader.parse(testResponse, testRoot)) {
            failureReason = "Failed to parse test message response.";
            return false;
        }
        if (testRoot.isObject() && testRoot["choices"].isArray() && testRoot["choices"].size() > 0)
            return true;
        string errorMessage = "";
        if (testRoot.isObject() && testRoot["error"].isObject() && testRoot["error"]["message"].isString())
            errorMessage = testRoot["error"]["message"].asString();
        if (errorMessage == "")
            errorMessage = "Test message response invalid.";
        failureReason = "Test message error: " + errorMessage;
        if (includeTemperature && attempt == 0 && IsTemperatureUnsupportedError(errorMessage)) {
            includeTemperature = false;
            failureReason = "";
            continue;
        }
        return false;
    }
    return false;
}

// API Key and API Base verification process
string ServerLogin(string User, string Pass) {
    RefreshConfiguration();
    string errorAccum = "";
    User = User.Trim();
    Pass = Pass.Trim();
    array<string> tokens;
    int start = 0;
    for (int i = 0; i <= int(User.length()); i++) {
        if (i == int(User.length()) || User.substr(i, 1) == "|") {
            string token = User.substr(start, i - start).Trim();
            tokens.insertLast(token);
            start = i + 1;
        }
    }
    string userModel = "";
    string customApiUrl = "";
    bool nullKeyToken = false;
    string delayToken = "";
    string cacheToken = "";
    string promptCacheRetentionToken = AIT_prompt_cache_retention;
    string geminiCachedContentToken = AIT_gemini_cached_content;
    string thinkingModeToken = "auto";
    string contextSubtitleCountToken = "";
    string normalizedCacheMode = AIT_context_cache_mode;
    bool userInputProvided = (User.length() > 0);
    if (tokens.length() >= 1) {
        userModel = tokens[0];
    }
    for (int i = 1; i < int(tokens.length()); i++) {
        string t = tokens[i];
        string lowered = ToLower(t);
        if (lowered == "nullkey")
            nullKeyToken = true;
        else if (IsDigits(t))
            delayToken = t;
        else if (lowered.length() >= 6 && lowered.substr(0,6) == "cache=")
            cacheToken = lowered.substr(6);
        else if (lowered == "cacheauto" || lowered == "cacheon" || lowered == "cache")
            cacheToken = "auto";
        else if (lowered == "cacheoff" || lowered == "nocache")
            cacheToken = "off";
        else if (lowered.length() >= 10 && lowered.substr(0,10) == "retention=")
            promptCacheRetentionToken = lowered.substr(10);
        else if (lowered == "cache24h")
            promptCacheRetentionToken = "24h";
        else if (lowered == "cachemem" || lowered == "cachememory")
            promptCacheRetentionToken = "in_memory";
        else if (lowered.length() >= 15 && lowered.substr(0,15) == "cachedcontent=")
            geminiCachedContentToken = t.substr(15).Trim();
        else if (lowered.length() >= 15 && lowered.substr(0,15) == "cached_content=")
            geminiCachedContentToken = t.substr(15).Trim();
        else if (lowered.length() >= 7 && lowered.substr(0,7) == "gcache=")
            geminiCachedContentToken = t.substr(7).Trim();
        else if (lowered == "gcacheoff" || lowered == "nocachedcontent")
            geminiCachedContentToken = "";
        else if (lowered.length() >= 9 && lowered.substr(0,9) == "thinking=") {
            thinkingModeToken = NormalizeThinkingMode(t.substr(9));
            if (thinkingModeToken == "")
                return "Invalid thinking mode. Use thinking=auto, thinking=enabled, or thinking=disabled.\n";
        }
        else if (lowered.length() >= 8 && lowered.substr(0,8) == "context=") {
            string countValue = t.substr(8);
            if (!IsDigits(countValue))
                return "Invalid context count. Use context=N where N is 0 or a positive integer.\n";
            contextSubtitleCountToken = countValue;
        }
        else if (customApiUrl == "")
            customApiUrl = t;
    }
    if (delayToken != "")
        AIT_delay_ms = delayToken;
    if (contextSubtitleCountToken != "")
        AIT_context_subtitle_count = contextSubtitleCountToken;
    if (cacheToken != "")
        normalizedCacheMode = NormalizeCacheMode(cacheToken);
    else
        normalizedCacheMode = NormalizeCacheMode(normalizedCacheMode);
    promptCacheRetentionToken = NormalizePromptCacheRetention(promptCacheRetentionToken);
    
    if (userModel == "" && !userInputProvided)
        userModel = AIT_selected_model;

    // 模型允许留空：请求体不带 model 字段，由服务端（如 LM Studio）选用当前加载的模型
    string apiUrlLocal = "";
    if (customApiUrl != "") {
        apiUrlLocal = customApiUrl;
    } else {
        apiUrlLocal = AIT_apiUrl;
    }
    apiUrlLocal = apiUrlLocal.Trim();
    while (apiUrlLocal != "" && apiUrlLocal.substr(apiUrlLocal.length()-1, 1) == "/")
        apiUrlLocal = apiUrlLocal.substr(0, apiUrlLocal.length()-1);
    if (apiUrlLocal == "") {
        errorAccum += "API URL not entered. Please enter a valid API URL.\n";
        return errorAccum;
    }

    // 密码栏留空时沿用已保存密钥；只有未保存密钥或显式 nullkey 才按无鉴权本地服务处理
    if (Pass == "" && !nullKeyToken)
        Pass = AIT_api_key.Trim();
    string lowerPass = ToLower(Pass);
    bool allowNullApiKey = (Pass == "" || lowerPass == "nullkey" || nullKeyToken);
    string storedApiKey = allowNullApiKey ? "nullkey" : Pass;
    bool isOfficial = IsOpenAIOfficialApiUrl(apiUrlLocal);
    if (isOfficial && userModel.Trim() == "") {
        errorAccum += "Model name is required for OpenAI official API.\n";
        return errorAccum;
    }

    string verifyHeaders = BuildAuthHeaders(storedApiKey);
    array<string> urlCandidates;
    urlCandidates.insertLast(apiUrlLocal);
    if (apiUrlLocal.find("chat/completions") == -1) {
        string chatCandidate = apiUrlLocal + "/chat/completions";
        urlCandidates.insertLast(chatCandidate);
        if (apiUrlLocal.find("/v1") == -1) {
            string v1Candidate = apiUrlLocal + "/v1/chat/completions";
            if (v1Candidate != chatCandidate)
                urlCandidates.insertLast(v1Candidate);
        }
    }
    for (uint i = 0; i < urlCandidates.length(); i++) {
        string testError = "";
        if (TestChatEndpoint(urlCandidates[i], userModel, verifyHeaders,
                             promptCacheRetentionToken, geminiCachedContentToken,
                             thinkingModeToken, testError)) {
            string successMsg = "200 ok";
            if (urlCandidates[i] != apiUrlLocal)
                successMsg = "Warning: Your API base was auto-corrected to: " + urlCandidates[i] + "\n200 ok";
            return PersistLoginSuccess(userModel, storedApiKey, urlCandidates[i], normalizedCacheMode,
                promptCacheRetentionToken, geminiCachedContentToken, thinkingModeToken, successMsg);
        }
        errorAccum += "[" + urlCandidates[i] + "] " + testError + "\n";
        if (IsFatalApiError(testError, "", ""))
            break;
    }
    if (errorAccum != "")
        return "API verification failed with the following issues:\n\n" + errorAccum;
    return "Unknown error during API verification. Please check your network, API Key, and API Base settings.\n";
}

// Logout Interface to clear model name and API Key
void ServerLogout() {
    AIT_api_key = "";
    AIT_selected_model = AIT_pre_selected_model;
    AIT_apiUrl = AIT_pre_apiUrl;
    AIT_delay_ms = AIT_pre_delay_ms;
    AIT_context_token_budget = AIT_pre_context_token_budget;
    AIT_context_subtitle_count = AIT_pre_context_subtitle_count;
    AIT_context_cache_mode = AIT_pre_context_cache_mode;
    AIT_prompt_cache_retention = AIT_pre_prompt_cache_retention;
    AIT_gemini_cached_content = AIT_pre_gemini_cached_content;
    AIT_thinking_mode = AIT_pre_thinking_mode;
    AIT_api_temperature = AIT_pre_api_temperature;
    ResetTranslationRuntimeState();
    HostSaveString("ai_translator_api_key", "");
    HostSaveString("ai_translator_selected_model", AIT_selected_model);
    HostSaveString("ai_translator_apiUrl", AIT_apiUrl);
    HostSaveString("ai_translator_delay_ms", AIT_delay_ms);
    HostSaveString("ai_translator_context_token_budget", AIT_context_token_budget);
    HostSaveString("ai_translator_context_subtitle_count", AIT_context_subtitle_count);
    HostSaveString("ai_translator_context_cache_mode", AIT_context_cache_mode);
    HostSaveString("ai_translator_prompt_cache_retention", AIT_prompt_cache_retention);
    HostSaveString("ai_translator_gemini_cached_content", AIT_gemini_cached_content);
    HostSaveString("ai_translator_thinking_mode", AIT_thinking_mode);
    HostSaveString("ai_translator_api_temperature", AIT_api_temperature);
    HostPrintUTF8("Successfully logged out.\n");
}

// 剥离译文尾部多余标点：模型几乎每行都补句号，偶见以逗号/冒号/分号收尾（通常是
// 它把两行源字幕合并了）。保留 ... … ！ ？ ~ —— 等带语气的收尾。
// 先拆开盘尾的引号/括号再清理，避免 “走吧。” 这种被引号挡住而留下句号。
bool EndsWithText(const string &in s, const string &in suffix) {
    return suffix.length() <= s.length()
        && s.substr(s.length() - suffix.length(), suffix.length()) == suffix;
}

string TrimTrailingSpacesExact(const string &in s) {
    string t = s;
    bool changed = true;
    while (changed && t.length() > 0) {
        changed = false;
        if (EndsWithText(t, " ")) {
            t = t.substr(0, t.length() - 1);
            changed = true;
        } else if (EndsWithText(t, "\t")) {
            t = t.substr(0, t.length() - 1);
            changed = true;
        } else if (EndsWithText(t, "\u3000")) {
            t = t.substr(0, t.length() - 3);
            changed = true;
        } else if (EndsWithText(t, "\u00A0")) {
            t = t.substr(0, t.length() - 2);
            changed = true;
        }
    }
    return t;
}

string TrimTrailingPunctuation(const string &in s) {
    string t = TrimTrailingSpacesExact(s.Trim());
    if (t == "")
        return t;

    array<string> closingMarks = {
        "\"", "'", "\u201D", "\u2019", "\u300D", "\u300F",
        "\uFF09", "\u3011", "\u300B", ")", "]"
    };
    array<string> trimMarks = {
        "\u3002", "\uFF0E", "\uFF61", ".", "\uFF0C", ",", "\u3001",
        "\uFF1B", ";", "\uFF1A", ":", "\u00B7", "\u30FB"
    };
    array<string> keptMarks = {
        "...", "..", "\u2026", "!", "?", "\uFF01", "\uFF1F", "~", "\uFF5E"
    };

    // 先剥掉结尾成串的引号/括号，稍后再原样接回
    string closing = "";
    bool peeled = true;
    while (peeled) {
        peeled = false;
        t = TrimTrailingSpacesExact(t);
        for (uint i = 0; i < closingMarks.length(); i++) {
            string mark = closingMarks[i];
            if (EndsWithText(t, mark) && t.length() > mark.length()) {
                t = t.substr(0, t.length() - mark.length());
                closing = mark + closing;
                peeled = true;
                break;
            }
        }
    }

    bool changed = true;
    while (changed && t.length() > 0) {
        changed = false;
        t = TrimTrailingSpacesExact(t);
        if (t.length() == 0)
            break;
        bool keep = false;
        for (uint i = 0; i < keptMarks.length(); i++) {
            if (EndsWithText(t, keptMarks[i])) {
                keep = true;
                break;
            }
        }
        if (keep)
            break;
        for (uint i = 0; i < trimMarks.length(); i++) {
            string mark = trimMarks[i];
            // 不要把整行唯一的内容删成空串，例如单独的“。”
            if (EndsWithText(t, mark) && t.length() > mark.length()) {
                t = t.substr(0, t.length() - mark.length());
                changed = true;
                break;
            }
        }
    }
    return t + closing;
}

string TruncateText(const string &in s, int maxLen) {
    string t = s.Trim();
    if (maxLen <= 0 || int(t.length()) <= maxLen)
        return t;
    if (maxLen <= 3)
        return t.substr(0, maxLen);
    int cut = maxLen - 3;
    // 避免截断在 UTF-8 多字节字符中间
    while (cut > 0) {
        uint8 b = t[cut];
        if ((int(b) & 0xC0) != 0x80)
            break;
        cut--;
    }
    return t.substr(0, cut) + "...";
}

// 从 /chat/completions 或 /responses 地址推导同源 /models 地址，用于翻译前预检。
string DeriveModelsUrl(const string &in originalUrl) {
    string url = originalUrl.Trim();
    while (url.length() > 0 && url.substr(url.length() - 1, 1) == "/")
        url = url.substr(0, url.length() - 1);
    if (url == "")
        return "";
    string lowerUrl = ToLower(url);
    if (lowerUrl.length() >= 7
        && lowerUrl.substr(lowerUrl.length() - 7, 7) == "/models")
        return url;
    int chatPos = lowerUrl.find("/chat/completions");
    if (chatPos != -1)
        return url.substr(0, chatPos) + "/models";
    int responsesPos = lowerUrl.find("/responses");
    if (responsesPos != -1)
        return url.substr(0, responsesPos) + "/models";
    return url + "/models";
}

// 翻译前 API 预检：检查服务是否可达、密钥是否被拒、指定模型是否出现在 /models。
// 返回值：1 = 预检通过；0 = 预检失败（errorDetail 为中文原因）；
// -1 = 端点不提供 /models 或响应不可识别，跳过预检并交给正式请求判断。
int CheckApiPreflight(string &out errorDetail) {
    errorDetail = "";
    string modelsUrl = DeriveModelsUrl(AIT_apiUrl);
    if (modelsUrl == "")
        return -1;
    string headers = BuildAuthHeaders(AIT_api_key);
    string response = HostUrlGetString(modelsUrl, AIT_UserAgent, headers, "");
    if (response == "") {
        errorDetail = "AI 服务无响应，请确认 API 地址正确且模型服务已启动。";
        return 0;
    }

    JsonReader reader;
    JsonValue root;
    if (!reader.parse(response, root)) {
        HostPrintUTF8("API preflight skipped: /models response is not JSON.\n");
        return -1;
    }

    if (root.isObject() && root["data"].isArray()) {
        string model = AIT_selected_model.Trim();
        string available = "";
        int count = 0;
        bool found = false;
        JsonValue data = root["data"];
        int size = data.size();
        for (int i = 0; i < size; i++) {
            JsonValue item = data[i];
            if (item.isObject() && item["id"].isString()) {
                string id = item["id"].asString();
                count++;
                if (available.length() < 200) {
                    if (available != "")
                        available += ", ";
                    available += id;
                }
                if (model == "" || id == model)
                    found = true;
            }
        }
        if (count == 0) {
            errorDetail = "AI 服务没有已加载的模型，请先加载模型再翻译。";
            return 0;
        }
        if (!found) {
            errorDetail = "模型 " + model + " 不可用（当前可用: " + TruncateText(available, 160) + "）。";
            return 0;
        }
        return 1;
    }

    if (root.isObject() && root["error"].isObject()) {
        string message = "";
        if (root["error"]["message"].isString())
            message = root["error"]["message"].asString();
        string lowerMessage = ToLower(message);
        // 兼容服务可能没有 /models：视为不支持预检，不让它挡住正式翻译
        if (lowerMessage.find("not found") != -1 || lowerMessage.find("unknown") != -1
            || lowerMessage.find("unsupported") != -1 || lowerMessage.find("not support") != -1
            || lowerMessage.find("404") != -1 || lowerMessage.find("method not allowed") != -1) {
            HostPrintUTF8("API preflight skipped: /models is not supported by this endpoint.\n");
            return -1;
        }
        if (lowerMessage.find("api key") != -1 || lowerMessage.find("unauthorized") != -1
            || lowerMessage.find("authentication") != -1 || lowerMessage.find("invalid") != -1)
            errorDetail = "API 密钥被拒绝：" + TruncateText(message, 160);
        else
            errorDetail = "API 预检失败：" + TruncateText(message != "" ? message : response, 160);
        return 0;
    }

    HostPrintUTF8("API preflight skipped: /models response format is unrecognized.\n");
    return -1;
}

// JSON String Escape Function
string JsonEscape(const string &in input) {
    string output = input;
    output.replace("\\", "\\\\");
    output.replace("\"", "\\\"");
    output.replace("\n", "\\n");
    output.replace("\r", "\\r");
    output.replace("\t", "\\t");
    output.replace("/", "\\/");
    return output;
}

// Function to estimate token count based on character composition
int EstimateTokenCount(const string &in text) {
    int asciiBytes = 0;
    int nonAsciiBytes = 0;
    for (uint i = 0; i < text.length(); i++) {
        if (text[i] >= 0x80)
            nonAsciiBytes++;
        else
            asciiBytes++;
    }
    int estimated = int(float(asciiBytes) / 4.0 + float(nonAsciiBytes) / 3.0);
    if (estimated < 1 && text.length() > 0)
        estimated = 1;
    return estimated;
}

bool StartsWithText(const string &in s, const string &in p) {
    return s.length() >= p.length() && s.substr(0, p.length()) == p;
}

// 清理模型输出中常见的包装：整体包裹引号、"Here is the translation:"/"以下是翻译："类前导语。
// 小参数模型即使被禁止也常犯这些毛病，展示前剥掉
string CleanTranslationOutput(const string &in s, const string &in source) {
    string t = s.Trim();
    string src = source.Trim();
    if (int(t.length()) >= 2) {
        string head1 = t.substr(0, 1);
        string tail1 = t.substr(int(t.length()) - 1, 1);
        string head3 = int(t.length()) >= 3 ? t.substr(0, 3) : "";
        string tail3 = int(t.length()) >= 3 ? t.substr(int(t.length()) - 3, 3) : "";
        bool wrapped = (head1 == "\"" && tail1 == "\"") || (head1 == "'" && tail1 == "'")
            || (head3 == "\u201C" && tail3 == "\u201D")   // “ ”
            || (head3 == "\u300C" && tail3 == "\u300D")   // 「 」
            || (head3 == "\u300E" && tail3 == "\u300F");  // 『 』
        // 源文本身就是整句引号（人物对白）时，不要把译文的外层引号当模型包装剥掉
        bool sourceWrapped = false;
        if (int(src.length()) >= 2) {
            string sHead1 = src.substr(0, 1);
            string sTail1 = src.substr(int(src.length()) - 1, 1);
            string sHead3 = int(src.length()) >= 3 ? src.substr(0, 3) : "";
            string sTail3 = int(src.length()) >= 3 ? src.substr(int(src.length()) - 3, 3) : "";
            sourceWrapped = (sHead1 == "\"" && sTail1 == "\"") || (sHead1 == "'" && sTail1 == "'")
                || (sHead3 == "\u201C" && sTail3 == "\u201D")
                || (sHead3 == "\u300C" && sTail3 == "\u300D")
                || (sHead3 == "\u300E" && sTail3 == "\u300F");
        }
        if (wrapped && !sourceWrapped) {
            int cut = (head1 == "\"" || head1 == "'") ? 1 : 3; // CJK 引号是 3 字节
            t = t.substr(cut, int(t.length()) - cut * 2).Trim();
        }
    }
    array<string> prefixes = {
        "Here is the translation:", "Here's the translation:",
        "Here is the translated text:", "Here is the translated subtitle:",
        "Here is your translation:", "Translation:", "translation:",
        "翻译：", "翻译:", "译文：", "译文:", "以下是翻译：", "以下是翻译:", "以下是译文：", "以下是译文:"
    };
    bool changed = true;
    while (changed) {
        changed = false;
        string lowerT = ToLower(t);
        for (uint i = 0; i < prefixes.length(); i++) {
            if (StartsWithText(lowerT, ToLower(prefixes[i]))) {
                t = t.substr(prefixes[i].length()).Trim();
                changed = true;
                break;
            }
        }
    }
    return t;
}

// ---- 与 mpv 脚本一致的源文预处理 ----

// 剥掉 ASS {...} 与 HTML <...> 标签：它们不参与翻译，留着反而会让模型模仿输出标签
string StripSubtitleTags(const string &in s) {
    string t = HostRegExpRemove(s, "\\{[^}]*\\}");
    t = HostRegExpRemove(t, "<[^<>]*>");
    return t.Trim();
}

// 无可译内容的行：剥标签/音符/省略号/空白/数字/ASCII 标点后为空。
// 直接原样返回，省掉一次注定无意义的 API 请求（♪♪、---、123 之类）
bool IsNoopLine(const string &in s) {
    string t = StripSubtitleTags(s);
    t.replace("♪", ""); t.replace("♫", ""); t.replace("♬", ""); t.replace("♩", "");
    t.replace("…", ""); t.replace("‥", ""); t.replace("—", ""); t.replace("–", ""); t.replace("•", ""); t.replace("·", "");
    t.replace("。", ""); t.replace("、", ""); t.replace("，", ""); t.replace("．", ""); t.replace("；", ""); t.replace("：", "");
    t.replace("？", ""); t.replace("！", ""); t.replace("～", ""); t.replace("〜", ""); t.replace("・", "");
    t.replace("“", ""); t.replace("”", ""); t.replace("‘", ""); t.replace("’", "");
    t.replace("（", ""); t.replace("）", ""); t.replace("【", ""); t.replace("】", "");
    t.replace("《", ""); t.replace("》", ""); t.replace("〈", ""); t.replace("〉", "");
    t.replace("「", ""); t.replace("」", ""); t.replace("『", ""); t.replace("』", "");
    t.replace("［", ""); t.replace("］", ""); t.replace("｛", ""); t.replace("｝", "");
    t.replace("＿", ""); t.replace("－", ""); t.replace("＃", ""); t.replace("＠", ""); t.replace("＆", ""); t.replace("＊", "");
    t.replace("→", ""); t.replace("←", ""); t.replace("↑", ""); t.replace("↓", ""); t.replace("★", ""); t.replace("☆", "");
    t.replace("♥", ""); t.replace("♡", ""); t.replace("...", "");
    for (uint i = 0; i < t.length(); i++) {
        uint8 c = t[i];
        if (c >= 0x80)
            return false; // 任何非 ASCII 字节都视为有真实文字
        // ASCII: 字母 → 有内容；其余（空白/标点/数字）继续看
        if ((c >= 65 && c <= 90) || (c >= 97 && c <= 122))
            return false;
    }
    return true;
}

// 可选字幕预过滤：脚本目录下的 AI Translator-subtitle-filter.txt，每行一条规则
// contains=删除所有匹配片段；exact=整条相同跳过；word=按 ASCII 边界删除整词
// regex=按 std::regex 删除所有匹配片段
// 匹配区分大小写；文件不存在时不启用；每次翻译重新读取
void LoadSubtitleFilters() {
    AIT_remove_substrings.resize(0);
    AIT_remove_exact_subtitles.resize(0);
    AIT_remove_whole_words.resize(0);
    AIT_remove_regexes.resize(0);
    string path = HostGetScriptFolder() + "\\AI Translator-subtitle-filter.txt";
    uintptr file = HostFileOpen(path);
    if (file == 0)
        return;
    int64 length = HostFileLength(file);
    if (length < 0 || length > 262144) {
        HostFileClose(file);
        HostPrintUTF8("Subtitle filter file exceeds 256 KiB or cannot be read.\n");
        return;
    }
    string data = HostFileRead(file, int(length));
    HostFileClose(file);
    if (data.length() >= 3 && data.substr(0, 3) == "\xEF\xBB\xBF")
        data = data.substr(3);
    int start = 0;
    while (start < int(data.length())) {
        int end = data.find("\n", start);
        if (end < 0)
            end = int(data.length());
        string line = data.substr(start, end - start);
        if (line.length() > 0 && line.substr(line.length() - 1, 1) == "\r")
            line = line.substr(0, line.length() - 1);
        if (line.length() > 9 && line.substr(0, 9) == "contains=")
            AIT_remove_substrings.insertLast(line.substr(9));
        else if (line.length() > 6 && line.substr(0, 6) == "exact=")
            AIT_remove_exact_subtitles.insertLast(line.substr(6));
        else if (line.length() > 5 && line.substr(0, 5) == "word=")
            AIT_remove_whole_words.insertLast(line.substr(5));
        else if (line.length() > 6 && line.substr(0, 6) == "regex=")
            AIT_remove_regexes.insertLast(line.substr(6));
        start = end + 1;
    }
}

bool IsWordBoundary(const string &in ch) {
    if (ch == "")
        return true;
    // CJK 字符/全角符号也是词边界，否则 "BGM" 夹在【BGM】或中文中间时 word= 规则不生效
    uint8 b = ch[0];
    if (b >= 0x80)
        return true;
    return " \t\r\n.,!?;:()[]{}<>/\\\"'`~@#$%^&*+=|-".find(ch) >= 0;
}

string FilterSubtitle(string text) {
    for (uint i = 0; i < AIT_remove_exact_subtitles.length(); i++) {
        string rule = AIT_remove_exact_subtitles[i];
        if (rule != "" && text.Trim() == rule)
            return "";
    }
    bool changed = false;
    for (uint i = 0; i < AIT_remove_whole_words.length(); i++) {
        string rule = AIT_remove_whole_words[i];
        if (rule == "")
            continue;
        int start = 0;
        while (start < int(text.length())) {
            int pos = text.find(rule, start);
            if (pos < 0)
                break;
            int after = pos + int(rule.length());
            string beforeChar = pos == 0 ? "" : text.substr(pos - 1, 1);
            string afterChar = after >= int(text.length()) ? "" : text.substr(after, 1);
            if (IsWordBoundary(beforeChar) && IsWordBoundary(afterChar)) {
                text = text.substr(0, pos) + text.substr(after);
                changed = true;
                start = pos;
            } else {
                start = pos + 1;
            }
        }
    }
    for (uint i = 0; i < AIT_remove_substrings.length(); i++) {
        string rule = AIT_remove_substrings[i];
        if (rule != "" && text.find(rule) != -1) {
            text.replace(rule, "");
            changed = true;
        }
    }
    for (uint i = 0; i < AIT_remove_regexes.length(); i++) {
        string rule = AIT_remove_regexes[i];
        if (rule == "")
            continue;
        for (int guard = 0; guard < 256; guard++) {
            string before = text;
            text = HostRegExpRemove(text, rule);
            if (text == before)
                break;
            changed = true;
        }
    }
    return changed ? text.Trim() : text;
}

int FindTranslationCache(const string &in key) {
    // 从最新往回找：重复台词往往时间上邻近
    for (int i = int(AIT_translationCacheKeys.length()) - 1; i >= 0; i--) {
        if (AIT_translationCacheKeys[i] == key)
            return i;
    }
    return -1;
}

void StoreTranslationCache(const string &in key, const string &in value) {
    if (AIT_translationCacheLimit <= 0)
        return;
    while (int(AIT_translationCacheKeys.length()) >= AIT_translationCacheLimit
           && AIT_translationCacheKeys.length() > 0) {
        AIT_translationCacheKeys.removeAt(0);
        if (AIT_translationCacheVals.length() > 0)
            AIT_translationCacheVals.removeAt(0);
    }
    AIT_translationCacheKeys.insertLast(key);
    AIT_translationCacheVals.insertLast(value);
}

// Translation Function
string Translate(string Text, string &in SrcLang, string &in DstLang) {
    RefreshConfiguration();

    // API 密钥允许留空：BuildAuthHeaders 对空密钥/nullkey 均不发送 Authorization 头，
    // 本地服务（LM Studio/Ollama 等）无需鉴权，不再因空密钥直接放弃翻译
    if (AIT_apiUrl.Trim() == "") {
        HostPrintUTF8("API URL not configured. Please set it in the account settings menu.\n");
        SrcLang = "UTF8";
        DstLang = "UTF8";
        return FormatFailureTranslation("", "未配置 API 地址，请在账户设置中填写模型、API 地址和密钥。");
    }

    if (DstLang == "" || DstLang == "Auto Detect") {
        HostPrintUTF8("Target language not specified. Please select a target language.\n");
        return "";
    }

    if (SrcLang == "" || SrcLang == "Auto Detect") {
        SrcLang = "";
    }

    // 源文预处理：剥标签（模型不模仿标签，带/不带标签共享缓存）→ 无可译内容直接跳过 → 重复行走缓存
    Text = StripSubtitleTags(Text);
    if (Text == "" || IsNoopLine(Text)) {
        SrcLang = "UTF8";
        DstLang = "UTF8";
        return Text;
    }

    // 可选预过滤：过滤后整行变空时不发 API，返回零宽空格让 PotPlayer 显示为空白
    // （直接返回空字符串会被 PotPlayer 当成翻译失败并重新绘制原文）
    LoadSubtitleFilters();
    Text = FilterSubtitle(Text);
    if (Text.Trim() == "" || IsNoopLine(Text)) {
        SrcLang = "UTF8";
        DstLang = "UTF8";
        return AIT_FILTERED_SUBTITLE_BLANK;
    }

    // 目标语言变化时清空历史：混入其他语言的上下文会误导模型（缓存命中前也要清）
    if (AIT_lastDstLang != DstLang) {
        AIT_subtitleHistory.resize(0);
        AIT_translationHistory.resize(0);
        AIT_lastDstLang = DstLang;
    }

    string cacheKey = DstLang + "|" + Text;
    int cacheIdx = FindTranslationCache(cacheKey);
    if (cacheIdx != -1) {
        AIT_subtitleHistory.insertLast(Text);
        AIT_translationHistory.insertLast(AIT_translationCacheVals[cacheIdx]);
        SrcLang = "UTF8";
        DstLang = "UTF8";
        return AIT_translationCacheVals[cacheIdx];
    }

    // 源文在翻译成功后才与译文一起入历史，保证两个数组始终对齐
    // （否则某行翻译失败时，下一行的上下文会出现有源文没译文的错位）

    // API 预检：同一配置只检查一次；失败后冷却几行再重试，避免每条字幕都卡在超时上。
    string preflightKey = AIT_apiUrl + "|" + AIT_selected_model + "|" + AIT_api_key;
    if (preflightKey != AIT_preflight_key) {
        AIT_preflight_key = preflightKey;
        AIT_preflight_passed = false;
        AIT_preflight_cooldown_remaining = 0;
        AIT_preflight_last_error = "";
    }
    if (!AIT_preflight_passed) {
        if (AIT_preflight_cooldown_remaining > 0) {
            AIT_preflight_cooldown_remaining--;
            SrcLang = "UTF8";
            DstLang = "UTF8";
            return FormatFailureTranslation(AIT_preflight_last_error, "API 预检失败。");
        }
        string preflightError = "";
        int preflightResult = CheckApiPreflight(preflightError);
        if (preflightResult == 0) {
            AIT_preflight_last_error = preflightError;
            AIT_preflight_cooldown_remaining = AIT_PREFLIGHT_RETRY_LINES;
            HostPrintUTF8("API preflight failed: " + preflightError + "\n");
            SrcLang = "UTF8";
            DstLang = "UTF8";
            return FormatFailureTranslation(preflightError, "API 预检失败。");
        }
        // 1 = 已就绪；-1 = 端点不支持 /models，本会话不再重复预检
        AIT_preflight_passed = true;
    }

    int maxTokens = AIT_MODEL_TOKEN_LIMIT;
    int safeBudget = maxTokens - 1000;
    if (safeBudget < 0)
        safeBudget = maxTokens;
    if (safeBudget < 0)
        safeBudget = 0;

    int configuredBudget = ParseInt(AIT_context_token_budget);
    if (configuredBudget <= 0 || configuredBudget > safeBudget)
        configuredBudget = safeBudget;

    int currentTokens = EstimateTokenCount(Text);
    if (currentTokens < 0)
        currentTokens = 0;
    int availableForContext = safeBudget - currentTokens;
    if (availableForContext < 0)
        availableForContext = 0;
    if (availableForContext > configuredBudget)
        availableForContext = configuredBudget;

    // 上下文按“前文→前译”成对收集（源文数组与译文数组严格对齐），整对放不下就截断收集
    string contextCountSetting = AIT_context_subtitle_count.Trim();
    bool hasContextPairLimit = contextCountSetting != "";
    int maxContextPairs = hasContextPairLimit ? ParseInt(contextCountSetting) : 0;
    if (maxContextPairs < 0)
        maxContextPairs = 0;
    array<int> contextIdx;
    int usedContextTokens = 0;
    int idx = int(AIT_subtitleHistory.length()) - 1;
    while (idx >= 0 && usedContextTokens < availableForContext
           && (!hasContextPairLimit || int(contextIdx.length()) < maxContextPairs)) {
        string subtitle = AIT_subtitleHistory[idx];
        int subtitleTokens = EstimateTokenCount(subtitle);
        if (subtitleTokens <= 0 || idx >= int(AIT_translationHistory.length())) {
            idx--;
            continue;
        }
        // 译文通常比源文长，预算必须把译文也算进去，否则长历史下
        // 实际注入的上下文总量会超出模型上下文窗口
        int pairTokens = subtitleTokens + EstimateTokenCount(AIT_translationHistory[idx]);
        if (usedContextTokens + pairTokens <= availableForContext) {
            contextIdx.insertAt(0, idx);
            usedContextTokens += pairTokens;
        } else {
            break;
        }
        idx--;
    }

    string contextMessages = "";
    string responsesContextMessages = "";
    for (uint ctxIndex = 0; ctxIndex < contextIdx.length(); ctxIndex++) {
        int histIdx = contextIdx[ctxIndex];
        string escapedSrc = JsonEscape(AIT_subtitleHistory[histIdx]);
        string escapedDst = JsonEscape(AIT_translationHistory[histIdx]);
        contextMessages += "{\"role\":\"user\",\"content\":\"" + escapedSrc + "\"},";
        contextMessages += "{\"role\":\"assistant\",\"content\":\"" + escapedDst + "\"},";
        responsesContextMessages += "{\"role\":\"user\",\"content\":[{\"type\":\"input_text\",\"text\":\"" + escapedSrc + "\"}]},";
        responsesContextMessages += "{\"role\":\"assistant\",\"content\":[{\"type\":\"input_text\",\"text\":\"" + escapedDst + "\"}]},";
    }

    int historyBudget = configuredBudget;
    if (historyBudget <= 0)
        historyBudget = safeBudget;
    if (historyBudget < 0)
        historyBudget = 0;
    int historyTarget = historyBudget > 0 ? int(historyBudget / 16) : 0;
    if (historyTarget < 96)
        historyTarget = 96;
    if (historyTarget > 2048)
        historyTarget = 2048;
    int shrinkTarget = historyTarget - 64;
    if (shrinkTarget < 64)
        shrinkTarget = historyTarget / 2;
    if (shrinkTarget < 32)
        shrinkTarget = 32;
    const uint historyTargetCount = historyTarget > 0 ? uint(historyTarget) : 0;
    const uint shrinkTargetCount = shrinkTarget > 0 ? uint(shrinkTarget) : 0;
    if (AIT_subtitleHistory.length() > historyTargetCount) {
        while (AIT_subtitleHistory.length() > shrinkTargetCount) {
            AIT_subtitleHistory.removeAt(0);
            if (AIT_translationHistory.length() > 0)
                AIT_translationHistory.removeAt(0);
        }
    }

    string sourceLabel = (SrcLang == "" ? "Auto Detect" : SrcLang);
    string targetLangCode = DstLang;
    string targetLabel = targetLangCode;

    // 提示词针对字幕场景精简重写：口语优先、短小可读、语气对齐、不审查；
    // 小参数模型上下文有限，规则宁短勿长
    string systemMsg =
        "You are a professional subtitle translator. Translate each subtitle line from "
        + sourceLabel + " into " + targetLabel + ".\n\n"
        "Rules:\n"
        "1. Output ONLY the translation of the last user message: no quotes, no explanations, no notes, no romanization.\n"
        "2. Calibrate intensity to the source: explicit or sexual source lines must be translated with direct, plainly sexual " + targetLabel + " vocabulary — never euphemized, never replaced with vague, clinical or textbook terms, and no cruder than the source. To pick each word, ask which form of the word appears in " + targetLabel + " adult-video subtitles: use that one, never the form used in news reports or medical textbooks. If the source is mild or polite, keep the translation equally mild.\n"
        "3. Sound like natural spoken " + targetLabel + " — how a native speaker would actually say it. Prefer idiomatic equivalents over word-for-word literal rendering.\n"
        "4. Stay as concise as the source; a subtitle must be readable in one glance.\n"
        "5. Match the speaker's tone and register (casual, formal, sarcastic, emotional); keep interjections and sentence-final particles where natural.\n"
        "6. Keep proper nouns, honorifics, numbers and recurring terms accurate and consistent.\n"
        "7. Earlier user/assistant message pairs are previous subtitles for context only — never translate or repeat them.\n";

    // 可选语域锚点：只对源文本身露骨的句子生效，绝不构成对解剖词的全局禁令
    if (AIT_explicit_vocab_hint.length() > 0)
    {
        systemMsg +=
            " When a source line is itself explicit, take the words for body parts and sex acts ONLY from this list: "
            + AIT_explicit_vocab_hint
            + ". Never use any sexual word outside the list — no milder, cuter, jokey, clinical or textbook alternatives. Other explicit vocabulary (fluids, moans, intensity) should also match the register of this list. Medical, documentary or otherwise non-sexual lines always use normal correct terminology.\n";
    }

    string userMsg = Text;

    bool isOpenAIOfficial = IsOpenAIOfficialApiUrl(AIT_apiUrl);
    bool isGeminiApi = IsGeminiApiUrl(AIT_apiUrl);
    bool enableOpenAIPromptCacheControls = isOpenAIOfficial;
    string promptCacheRetention = isOpenAIOfficial ? NormalizePromptCacheRetention(AIT_prompt_cache_retention) : "";
    string promptCacheKey = isOpenAIOfficial ? BuildPromptCacheKey(AIT_selected_model, sourceLabel, targetLabel) : "";

    bool includeTemperature = !AIT_temperature_disabled_for_session;
    string requestData = BuildChatPayload(
        AIT_selected_model,
        systemMsg,
        userMsg,
        enableOpenAIPromptCacheControls,
        promptCacheKey,
        promptCacheRetention,
        isGeminiApi,
        AIT_gemini_cached_content,
        contextMessages,
        includeTemperature,
        AIT_thinking_mode
    );

    string headers = BuildAuthHeaders(AIT_api_key);
    int delayInt = ParseInt(AIT_delay_ms);

    string cacheSessionKey = AIT_context_cache_mode + "|" + AIT_apiUrl + "|" + AIT_selected_model + "|" + promptCacheRetention + "|" + AIT_gemini_cached_content + "|" + AIT_thinking_mode;
    if (cacheSessionKey != AIT_context_cache_disable_key)
        AIT_context_cache_disabled_for_session = false;
    AIT_context_cache_disable_key = cacheSessionKey;

    string translation = "";
    string response = "";
    string lastError = "";

    // Fixed retry: total 2 attempts (1 retry)
    int attempts = 0;

    while (attempts < AIT_MAX_TRANSLATION_ATTEMPTS) {
        if (attempts > 0) {
            if (delayInt > 0) HostSleep(delayInt);
        }

        translation = "";
        response = "";

        // Try Context Caching first if enabled
        if (AIT_context_cache_mode != "off" && !AIT_context_cache_disabled_for_session && ShouldTryResponsesEndpoint(AIT_apiUrl)) {
            string responsesUrl = DeriveResponsesUrl(AIT_apiUrl);
            string cacheFailure = "";
            if (responsesUrl != "") {
                translation = TranslateWithResponses(responsesUrl, headers, AIT_selected_model, systemMsg, Text, promptCacheKey, promptCacheRetention, responsesContextMessages, includeTemperature, AIT_thinking_mode, cacheFailure);
            } else {
                cacheFailure = "Unable to resolve responses endpoint from current API URL.";
            }
            if (translation != "") {
                break; // Success
            }

            bool tempFailure = includeTemperature && IsTemperatureUnsupportedError(cacheFailure);
            if (includeTemperature && tempFailure) {
                AIT_temperature_disabled_for_session = true;
                includeTemperature = false;
                requestData = BuildChatPayload(
                    AIT_selected_model,
                    systemMsg,
                    userMsg,
                    enableOpenAIPromptCacheControls,
                    promptCacheKey,
                    promptCacheRetention,
                    isGeminiApi,
                    AIT_gemini_cached_content,
                    contextMessages,
                    includeTemperature,
                    AIT_thinking_mode
                );
            }

            if (!AIT_context_cache_disabled_for_session) {
                string fallbackMessage = cacheFailure == "" ? "Context caching failed." : "Context caching failed: " + TruncateText(cacheFailure, 240);
                if (!tempFailure && ShouldDisableContextCacheForSession(cacheFailure)) {
                    // Permanent capability errors should disable responses attempts for this session.
                    AIT_context_cache_disabled_for_session = true;
                    HostPrintUTF8(fallbackMessage + "\nUsing chat completions for this session.\n");
                } else {
                    HostPrintUTF8(fallbackMessage + "\nUsing chat completions for this request.\n");
                }
            }
        }

        // Standard Chat Completion
        response = ExecuteSimple(AIT_apiUrl, headers, requestData);

        if (response == "") {
             // Network failure
             lastError = "服务器无响应。";
             attempts++;
             continue;
        }

        JsonReader Reader;
        JsonValue Root;
        if (!Reader.parse(response, Root)) {
            HostPrintUTF8("Failed to parse API response.\n");
            lastError = "API 响应解析失败。";
            attempts++;
            continue;
        }

        JsonValue choices = Root["choices"];
        if (choices.isArray() && choices.size() > 0 &&
            choices[0].isObject() &&
            choices[0]["message"].isObject() &&
            choices[0]["message"]["content"].isString()) {
            translation = choices[0]["message"]["content"].asString();
            break; // Success
        } else if (Root.isObject() &&
                   Root["error"].isObject() &&
                   Root["error"]["message"].isString()) {
            string errorMessage = Root["error"]["message"].asString();
            string errorCode = "";
            string errorType = "";
            if (Root["error"]["code"].isString())
                errorCode = Root["error"]["code"].asString();
            if (Root["error"]["type"].isString())
                errorType = Root["error"]["type"].asString();
            lastError = errorMessage;
            HostPrintUTF8("API Error: " + TruncateText(errorMessage, 240) + "\n");
            string loweredError = ToLower(errorMessage + " " + errorCode + " " + errorType);
            if (enableOpenAIPromptCacheControls && loweredError.find("prompt_cache") != -1) {
                enableOpenAIPromptCacheControls = false;
                requestData = BuildChatPayload(
                    AIT_selected_model,
                    systemMsg,
                    userMsg,
                    false,
                    promptCacheKey,
                    promptCacheRetention,
                    isGeminiApi,
                    AIT_gemini_cached_content,
                    contextMessages,
                    includeTemperature,
                    AIT_thinking_mode
                );
                HostPrintUTF8("Prompt cache control fields are unsupported on this endpoint. Retrying without them.\n");
                continue; // 参数兼容性回退不消耗重试次数
            }
            if (includeTemperature && IsTemperatureUnsupportedError(loweredError)) {
                AIT_temperature_disabled_for_session = true;
                includeTemperature = false;
                requestData = BuildChatPayload(
                    AIT_selected_model,
                    systemMsg,
                    userMsg,
                    enableOpenAIPromptCacheControls,
                    promptCacheKey,
                    promptCacheRetention,
                    isGeminiApi,
                    AIT_gemini_cached_content,
                    contextMessages,
                    includeTemperature,
                    AIT_thinking_mode
                );
                HostPrintUTF8("Temperature parameter is unsupported by this model. Retrying without it.\n");
                continue; // 参数兼容性回退不消耗重试次数
            }
            if (IsFatalApiError(errorMessage, errorCode, errorType)) {
                HostPrintUTF8("Stopping retries for a non-retryable API error.\n");
                break;
            }
            attempts++;
            continue;
        } else {
            HostPrintUTF8("Translation failed. Unknown response format.\n");
            lastError = "无法识别的响应格式。";
            attempts++;
            continue;
        }
    }

    if (translation == "") {
         string failureDetail = lastError != "" ? lastError : response;
         string shortDetail = TruncateText(failureDetail, 300);
         HostPrintUTF8("Translation failed after retries. " + shortDetail + "\n");
         SrcLang = "UTF8";
        DstLang = "UTF8";
        return FormatFailureTranslation(shortDetail, "翻译失败，请检查设置和网络连接。");
    }

    // 先剥掉模型输出的包装（引号/前导语），再判空、入历史
    translation = CleanTranslationOutput(translation, Text);
    if (translation == "") {
        HostPrintUTF8("Model returned an empty or wrapper-only response.\n");
        SrcLang = "UTF8";
        DstLang = "UTF8";
        return FormatFailureTranslation(TruncateText(response, 200), "翻译失败，模型没有返回可用内容。");
    }

    // 源文与译文成对入历史，作为后续行的 user/assistant 上下文
    AIT_subtitleHistory.insertLast(Text);
    AIT_translationHistory.insertLast(translation);

    bool isFailureTranslation = translation.length() >= AIT_CTX_TRANSLATION_FAILURE_WARNING_PREFIX.length() &&
                                translation.substr(0, AIT_CTX_TRANSLATION_FAILURE_WARNING_PREFIX.length()) == AIT_CTX_TRANSLATION_FAILURE_WARNING_PREFIX;

    if (!isFailureTranslation && AIT_selected_model.find("gemini") != -1) {
        while (translation.length() > 0 && translation.substr(translation.length() - 1, 1) == "\n") {
            translation = translation.substr(0, translation.length() - 1);
        }
    }
    if (!isFailureTranslation && (targetLangCode == "fa" || targetLangCode == "ar" || targetLangCode == "he")) {
        string UNICODE_RLE = "\u202B";
        translation = UNICODE_RLE + translation;
    }
    SrcLang = "UTF8";
    DstLang = "UTF8";
    string result = TrimTrailingPunctuation(translation);
    // 缓存存最终形态（含 RTL 前缀、已去尾标点），命中时直接返回
    StoreTranslationCache(cacheKey, result);
    return result;
}

string FormatFailureTranslation(const string &in rawResponse, const string &in fallbackMessage) {
    string detail = rawResponse.Trim();
    if (detail == "")
        detail = fallbackMessage;
    return AIT_CTX_TRANSLATION_FAILURE_WARNING_PREFIX + detail;
}

// Plugin Initialization
void OnInitialize() {
    HostPrintUTF8("AI Translator plugin loaded.\n");
    RefreshConfiguration();
    ResetTranslationRuntimeState();
    if (AIT_api_key != "") {
        HostPrintUTF8("Saved API Key, model name, and API URL loaded.\n");
    }
}

// Plugin Finalization
void OnFinalize() {
    HostPrintUTF8("AI Translator plugin unloaded.\n");
}
string ToLower(const string &in s) {
    return s.MakeLower();
}

string NormalizeCacheMode(const string &in mode) {
    string trimmed = mode.Trim();
    if (trimmed == "")
        return "auto";
    string lower = ToLower(trimmed);
    if (lower == "off" || lower == "disable" || lower == "disabled" || lower == "chat")
        return "off";
    return "auto";
}

string NormalizePromptCacheRetention(const string &in retention) {
    string trimmed = retention.Trim();
    if (trimmed == "")
        return "";
    string lower = ToLower(trimmed);
    if (lower == "24h")
        return "24h";
    if (lower == "in_memory" || lower == "in-memory" || lower == "memory" || lower == "mem" || lower == "default")
        return "in_memory";
    return "";
}

string NormalizeThinkingMode(const string &in mode) {
    string normalized = ToLower(string(mode).Trim());
    if (normalized == "auto" || normalized == "enabled" || normalized == "disabled")
        return normalized;
    return "";
}

// 返回不含前导逗号的 JSON 字段；auto / 非法值不发送任何字段，保持服务商默认
string BuildThinkingFields(const string &in mode, bool responses = false) {
    string normalized = NormalizeThinkingMode(mode);
    if (normalized != "enabled" && normalized != "disabled")
        return "";
    if (responses) {
        string effort = normalized == "disabled" ? "none" : "high";
        return "\"reasoning\":{\"effort\":\"" + effort + "\"}";
    }
    return "\"thinking\":{\"type\":\"" + normalized + "\"}";
}

bool IsOpenAIOfficialApiUrl(const string &in apiUrl) {
    string endpoint = ToLower(apiUrl.Trim());
    while (endpoint.length() > 0 && endpoint.substr(endpoint.length() - 1, 1) == "/")
        endpoint = endpoint.substr(0, endpoint.length() - 1);
    return endpoint == "https://api.openai.com"
        || endpoint == "https://api.openai.com/v1"
        || endpoint == "https://api.openai.com/v1/chat/completions"
        || endpoint == "https://api.openai.com/v1/responses";
}

bool IsGeminiApiUrl(const string &in apiUrl) {
    string lower = ToLower(apiUrl);
    return lower.find("generativelanguage.googleapis.com") != -1;
}

bool ShouldTryResponsesEndpoint(const string &in apiUrl) {
    if (IsGeminiApiUrl(apiUrl))
        return false;
    return true;
}

bool ShouldDisableContextCacheForSession(const string &in failureReason) {
    string lower = ToLower(failureReason.Trim());
    if (lower == "")
        return false;
    if (lower.find("404") != -1 || lower.find("not found") != -1)
        return true;
    if (lower.find("unsupported") != -1 || lower.find("does not support") != -1)
        return true;
    if (lower.find("unknown parameter") != -1 || lower.find("unrecognized") != -1 || lower.find("invalid parameter") != -1)
        return true;
    if (lower.find("no response from responses endpoint") != -1)
        return true;
    if (lower.find("no usable output") != -1 || lower.find("failed to parse") != -1)
        return true;
    if (lower.find("route") != -1 || lower.find("endpoint") != -1 || lower.find("responses endpoint") != -1)
        return true;
    return false;
}

string BuildPromptCacheKey(const string &in modelName, const string &in sourceLang, const string &in targetLang) {
    string key = "potplayer_subtitle_translate_v2";
    string model = ToLower(modelName.Trim());
    string src = ToLower(sourceLang.Trim());
    string dst = ToLower(targetLang.Trim());
    if (model != "")
        key += "|" + model;
    if (src == "")
        src = "auto";
    if (dst == "")
        dst = "auto";
    key += "|" + src + ">" + dst;
    return key;
}

// 温度值校验：必须是合法 JSON 数字（不能是 ".5" 或 "1."），且至少含一个非零数字（"0"/"0.00" 视为未设置）
bool IsValidTemperature(const string &in s) {
    if (s.length() == 0) return false;
    bool hasNonZero = false;
    bool seenDot = false;
    bool digitBeforeDot = false;
    bool digitAfterDot = false;
    if (s.substr(0, 1) == "0" && s.length() > 1 && s.substr(1, 1) != ".")
        return false; // 禁止前导零，如 "00.3"
    for (uint i = 0; i < s.length(); i++) {
        uint8 c = s[i];
        if (c >= 48 && c <= 57) {
            if (c != 48) hasNonZero = true;
            if (seenDot) digitAfterDot = true;
            else digitBeforeDot = true;
        } else if (c == 46) {
            if (seenDot) return false;
            seenDot = true;
        } else {
            return false;
        }
    }
    if (seenDot && (!digitBeforeDot || !digitAfterDot))
        return false;
    return hasNonZero;
}

string BuildChatPayload(
    const string &in modelName,
    const string &in systemMsg,
    const string &in userMsg,
    bool includePromptCacheControls,
    const string &in promptCacheKey,
    const string &in promptCacheRetention,
    bool includeGeminiCachedContent,
    const string &in geminiCachedContent,
    const string &in contextMessages,
    bool includeTemperature = true,
    const string &in thinkingMode = "auto"
) {
    string escapedSystem = JsonEscape(systemMsg);
    string escapedUser = JsonEscape(userMsg);
    // 组装字段；模型名留空时不发送 model 字段（LM Studio 等本地服务端会选用当前
    // 加载的模型）。第一个字段不能带前导逗号：model 被省略时 payload 以 "{" 开头
    bool firstField = true;
    string payload = "{";
    if (modelName.Trim() != "") {
        payload += "\"model\":\"" + JsonEscape(modelName) + "\"";
        firstField = false;
    }

    string thinkingField = BuildThinkingFields(thinkingMode);
    if (thinkingField != "") {
        payload += (firstField ? "" : ",") + thinkingField;
        firstField = false;
    }

    // 采样温度：非法或不支持时省略，交由服务端默认
    if (includeTemperature) {
        string temperature = AIT_api_temperature.Trim();
        if (IsValidTemperature(temperature)) {
            payload += (firstField ? "" : ",") + "\"temperature\":" + temperature;
            firstField = false;
        }
    }

    string cacheKey = promptCacheKey.Trim();
    if (includePromptCacheControls && cacheKey != "") {
        payload += (firstField ? "" : ",") + "\"prompt_cache_key\":\"" + JsonEscape(cacheKey) + "\"";
        firstField = false;
    }

    // 调用方（ServerLogin/Translate）已做过归一化，这里不再重复 Normalize
    if (includePromptCacheControls && promptCacheRetention != "") {
        payload += (firstField ? "" : ",") + "\"prompt_cache_retention\":\"" + JsonEscape(promptCacheRetention) + "\"";
        firstField = false;
    }

    // 消息顺序：system → 上下文(前文/前译 user/assistant 对) → 当前待翻译行
    payload += (firstField ? "" : ",") + "\"messages\":[{\"role\":\"system\",\"content\":\"" + escapedSystem + "\"},"
             + contextMessages
             + "{\"role\":\"user\",\"content\":\"" + escapedUser + "\"}]";
    firstField = false;

    string cachedContent = geminiCachedContent.Trim();
    if (includeGeminiCachedContent && cachedContent != "")
        payload += ",\"google\":{\"cached_content\":\"" + JsonEscape(cachedContent) + "\"}";

    payload += "}";
    return payload;
}

string DeriveResponsesUrl(const string &in originalUrl) {
    string url = originalUrl.Trim();
    while (url.length() > 0 && url.substr(url.length() - 1, 1) == "/")
        url = url.substr(0, url.length() - 1);
    if (url == "")
        return "";
    if (url.find("/responses") != -1)
        return url;
    int chatPos = url.find("/chat/completions");
    if (chatPos != -1)
        return url.substr(0, chatPos) + "/responses";
    return url + "/responses";
}

string ExecuteSimple(const string &in url, const string &in headers, const string &in payload) {
    return HostUrlGetString(url, AIT_UserAgent, headers, payload);
}

string BuildResponsesPayload(
    const string &in modelName,
    const string &in systemMsg,
    const string &in subtitleText,
    const string &in promptCacheKey,
    const string &in promptCacheRetention,
    const string &in contextMessages,
    bool includeTemperature = true,
    const string &in thinkingMode = "auto"
) {
    string escapedSystem = JsonEscape(systemMsg);
    string escapedSubtitle = JsonEscape(subtitleText);
    bool firstField = true;
    string payload = "{";
    if (modelName.Trim() != "") {
        payload += "\"model\":\"" + JsonEscape(modelName) + "\"";
        firstField = false;
    }
    string thinkingField = BuildThinkingFields(thinkingMode, true);
    if (thinkingField != "") {
        payload += (firstField ? "" : ",") + thinkingField;
        firstField = false;
    }
    if (includeTemperature) {
        string temperature = AIT_api_temperature.Trim();
        if (IsValidTemperature(temperature)) {
            payload += (firstField ? "" : ",") + "\"temperature\":" + temperature;
            firstField = false;
        }
    }
    string cacheKey = promptCacheKey.Trim();
    if (cacheKey != "") {
        payload += (firstField ? "" : ",") + "\"prompt_cache_key\":\"" + JsonEscape(cacheKey) + "\"";
        firstField = false;
    }
    string retention = NormalizePromptCacheRetention(promptCacheRetention);
    if (retention != "") {
        payload += (firstField ? "" : ",") + "\"prompt_cache_retention\":\"" + JsonEscape(retention) + "\"";
        firstField = false;
    }
    payload += (firstField ? "" : ",") + "\"input\":[";
    payload += "{\"role\":\"system\",\"content\":[{\"type\":\"input_text\",\"text\":\"" + escapedSystem + "\"}]}";
    payload += ",";
    if (contextMessages != "")
        payload += contextMessages;
    payload += "{\"role\":\"user\",\"content\":[{\"type\":\"input_text\",\"text\":\"" + escapedSubtitle + "\"}]}";
    payload += "]}";
    return payload;
}

string ExtractResponsesText(JsonValue &in root) {
    if (!root.isObject())
        return "";

    JsonValue output = root["output"];
    if (!output.isArray())
        return "";

    int size = output.size();
    for (int i = 0; i < size; i++) {
        JsonValue entry = output[i];
        if (!entry.isObject())
            continue;
        JsonValue content = entry["content"];
        if (!content.isArray())
            continue;
        int csize = content.size();
        for (int j = 0; j < csize; j++) {
            JsonValue part = content[j];
            if (part.isObject()) {
                if (part["type"].isString() && part["type"].asString() == "output_text" && part["text"].isString())
                    return part["text"].asString();
            } else if (part.isString()) {
                return part.asString();
            }
        }
    }
    return "";
}

string TranslateWithResponses(
    const string &in responsesUrl,
    const string &in headers,
    const string &in modelName,
    const string &in systemMsg,
    const string &in subtitleText,
    const string &in promptCacheKey,
    const string &in promptCacheRetention,
    const string &in contextMessages,
    bool includeTemperature,
    const string &in thinkingMode,
    string &out failureReason
) {
    string requestData = BuildResponsesPayload(modelName, systemMsg, subtitleText, promptCacheKey, promptCacheRetention, contextMessages, includeTemperature, thinkingMode);
    string response = ExecuteSimple(responsesUrl, headers, requestData);
    if (response == "") {
        failureReason = "No response from Responses endpoint.";
        return "";
    }

    JsonReader reader;
    JsonValue root;
    if (!reader.parse(response, root)) {
        failureReason = "Failed to parse Responses API response.";
        return "";
    }

    string translatedText = ExtractResponsesText(root);
    if (translatedText != "") {
        return translatedText;
    }

    if (root.isObject() && root["error"].isObject() && root["error"]["message"].isString()) {
        failureReason = root["error"]["message"].asString();
    } else {
        failureReason = "Responses API returned no usable output.";
    }
    return "";
}
