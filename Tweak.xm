#import <UIKit/UIKit.h>
#import <SpringBoard/SpringBoard.h>

// Объявляем приватный класс и метод, которые будем хукать
@interface SBIconView : UIView
- (void)setIconImageInfo:(SBIconImageInfo)info;
@end

// Структура, описывающая размер иконки (актуально для iOS 18)
typedef struct {
    CGSize size;
    CGFloat scale;
    CGFloat cornerRadius;
} SBIconImageInfo;

%hook SBIconView

// Хукаем метод, который устанавливает информацию об изображении иконки
- (void)setIconImageInfo:(SBIconImageInfo)info {
    // Задаем желаемый масштаб, например, 1.2 для увеличения на 20%
    CGFloat scaleFactor = 1.2; 
    info.size.width *= scaleFactor;
    info.size.height *= scaleFactor;
    info.cornerRadius *= scaleFactor;
    
    // Вызываем оригинальный метод с измененными параметрами
    %orig(info);
}

%end
