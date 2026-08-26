namespace Cruncher.Script.Lexer
{
    public enum TokenType : byte
    {
        EOF,

        IDENTIFIER,
        NUMBER,
        STRING,
        BOOL,

        L_PAREN,
        R_PAREN,

        COMMA,

        //File Type
        FT_TEXT,
        FT_BINARY,

        //Functions

        #region 2.0.0
        REQUIRE_VERSION,
        ALIAS,
        ADD_PACKAGE,
        ADD_FILE,
        ADD_FOLDER,
        #endregion

        #region 2.1.0
        OUTPUT_EXTENSION,
        OUTPUT_DIR,
        #endregion

        #region 2.2.1
        REJECT,
        REJECT_FOLDER,
        #endregion

        #region 2.2.2
        REJECT_EXTENSION,
        #endregion

        #region 3.1
        SET_PRIORITY,
        #endregion
    }

    public static class TokenTypeExtensions
    {
        public static bool IsFileType(this TokenType type) =>
            type is TokenType.FT_TEXT or TokenType.FT_BINARY;
    }
}