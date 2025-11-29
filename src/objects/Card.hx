package objects;

enum CardColor {
    RED;
    YELLOW;
    GREEN;
    BLUE;
    WILD;
}

class Card extends FlxSpriteGroup {
    public var number:Int;
    public var cardColor:CardColor;
    public var wildCard(get, never):Bool;
    function get_wildCard() return (cardColor ?? RED) == WILD;

    var cardWidth:Float = 0;
    var cardHeight:Float = 0;

    public function new(x:Float = 0, y:Float = 0, size:Int = 120, number:Int = 0, cardColor:CardColor = RED) {
        this.number = number;
        this.cardColor = cardColor;

        cardWidth = size;
        cardHeight = size / 0.64;

        super(x, y);
        var cardBG = new FlxSprite();
        cardBG.makeGraphic(size, int(size / 0.64), 0x0);
        FlxSpriteUtil.drawRect(cardBG, 0, 0, cardWidth, cardHeight, getColor(cardColor),
            {thickness: size / 12, color: -1},
            {smoothing: true}
        );
        add(cardBG);

        if (wildCard) {
            var tmp = new WildSprite(0, 0, size / 1.5);
            tmp.setPosition(
                (this.width  - tmp.width ) / 2,
                (this.height - tmp.height) / 2
            );
            add(tmp);
        } else {
            var numberTxt = new FlxText(0, 0, this.width, string(number));
            numberTxt.setFormat(null, int(size / 1.5), 0xFFFFFFFF, CENTER, SHADOW, 0xFF000000);
            numberTxt.borderSize = int(FlxMath.bound(size / 15, 2, size / 15));
            numberTxt.y = (this.height - numberTxt.height) / 2;
            add(numberTxt);
        }
    }

    public static function getColor(col:CardColor) {
        return switch(col) {
            case RED: 0xFFFF0000;
            case YELLOW: 0xFFFFFF00;
            case GREEN: 0xFF00FF00;
            case BLUE: 0xFF4444FF;
            default: 0xFF262626;
        }
    }
}

class WildSprite extends FlxSpriteGroup {
    public function new(x:Float = 0, y:Float = 0, size:Float = 50) {
        super(x, y);

        final cols = [ for ( col in [RED, YELLOW, GREEN, BLUE] ) Card.getColor(col) ];
        for (i => col in cols) {
            var colGraphic = new FlxSprite((i % 2) * size / 2, int(i / 2) * size / 2);
            colGraphic.makeGraphic(int(size/2), int(size/2), col);

            add(colGraphic);
        }
    }
}