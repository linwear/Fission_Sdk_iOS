//
//  FBTutorialViewController.m
//  FissionBluetooth
//
//  Created by 裂变智能 on 2023/3/10.
//

#import "FBTutorialViewController.h"

@interface FBTutorialViewController () <UIScrollViewDelegate>

@property (nonatomic, strong) UIScrollView *scrollView;

@property (nonatomic, strong) CHIPageControlFresno *pageControl;

@property (nonatomic, assign) NSInteger currentPage;

@end

@implementation FBTutorialViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    self.navigationItem.title = LWLocalizbleString(@"Tutorial");
    
    FBTutorialItemModel *model_1 = FBTutorialItemModel.new;
    model_1.imageName = @"tutorial_0";
    model_1.title = [NSString stringWithFormat:@"%@\n%@", LWLocalizbleString(@"Take [i4 Assistant] as an example"), LWLocalizbleString(@"1. Open the website https://www.i4.cn/ on the computer, download and install [i4]")];
    
    FBTutorialItemModel *model_2 = FBTutorialItemModel.new;
    model_2.imageName = @"tutorial_1";
    model_2.title = LWLocalizbleString(@"2. Use a data cable to connect your iPhone to the computer\n①. Click [My Devices]\n②. Click [Application Management]\n③. Click FissionBluetooth APP [Browse] to open the file management");
    
    NSString *imageName_1 = nil;
    NSString *title_1 = nil;
    if (self.tutorialType == FBTutorialType_Firmware) {
        imageName_1 = @"tutorial_2_1";
        title_1 = @"FBFirmwareFile";
    } else if (self.tutorialType == FBTutorialType_AutomaticOTA) {
        imageName_1 = @"tutorial_2_2";
        title_1 = @"FBAutomaticOTAFile";
    } else if (self.tutorialType == FBTutorialType_JSApp) {
        imageName_1 = @"tutorial_2_3";
        title_1 = @"FBJSAppFile";
    }
    FBTutorialItemModel *model_3 = FBTutorialItemModel.new;
    model_3.imageName = imageName_1;
    model_3.title = [NSString stringWithFormat:LWLocalizbleString(@"3. FissionBluetooth APP file management\n①. Click [Documents]\n②. Double-click to open [%@]"), title_1];
    
    NSString *imageName_2 = nil;
    if (self.tutorialType == FBTutorialType_Firmware) {
        imageName_2 = @"tutorial_3_1";
    } else if (self.tutorialType == FBTutorialType_AutomaticOTA) {
        imageName_2 = @"tutorial_3_2";
    } else if (self.tutorialType == FBTutorialType_JSApp) {
        imageName_2 = @"tutorial_3_3";
    }
    FBTutorialItemModel *model_4 = FBTutorialItemModel.new;
    model_4.imageName = imageName_2;
    model_4.title = LWLocalizbleString(@"4. There are two ways to import files:\n①. Click [Import] - [Select File] and select the bin file you want to import locally\n②. Drag the bin file you want to import locally to this list");
    
    NSString *imageName_3 = nil;
    if (self.tutorialType == FBTutorialType_Firmware) {
        imageName_3 = @"tutorial_4_1";
    } else if (self.tutorialType == FBTutorialType_AutomaticOTA) {
        imageName_3 = @"tutorial_4_2";
    } else if (self.tutorialType == FBTutorialType_JSApp) {
        imageName_3 = @"tutorial_4_3";
    }
    FBTutorialItemModel *model_5 = FBTutorialItemModel.new;
    model_5.imageName = imageName_3;
    model_5.title = LWLocalizbleString(@"5. After the import is successful, refresh the APP page, you can see the file you just imported, click to select it for OTA");
    
    NSArray *items = @[model_1, model_2, model_3, model_4, model_5];

    // scrollView
    UIScrollView *scrollView = UIScrollView.new;
    scrollView.backgroundColor = UIColorBlack;
    scrollView.pagingEnabled = YES;
    scrollView.delegate = self;
    [self.view addSubview:scrollView];
    [scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
        make.top.mas_equalTo(FBNavigationBarHeight);
    }];
    self.scrollView = scrollView;
    
    self.currentPage = 0;
    UIScrollView *previousPage = nil;
    for (int k = 0; k < items.count; k++) {
        FBTutorialItemModel *model = items[k];
        
        UIScrollView *scroll = UIScrollView.new;
        scroll.backgroundColor = UIColorClear;
        scroll.delegate = self;
        scroll.minimumZoomScale = 1.0;
        scroll.maximumZoomScale = 2.0;
        [scrollView addSubview:scroll];
        [scroll mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.equalTo(scrollView);
            make.width.height.equalTo(scrollView);
            if (previousPage) {
                make.left.equalTo(previousPage.mas_right);
            } else {
                make.left.equalTo(scrollView);
            }
            if (k == items.count - 1) {
                make.right.equalTo(scrollView);
            }
        }];
        previousPage = scroll;
        
        
        UIImageView *imageView = UIImageView.new;
        imageView.image = UIImageMake(model.imageName);
        imageView.contentMode = UIViewContentModeScaleAspectFit;
        [scroll addSubview:imageView];
        
        
        QMUILabel *titleLab = [[QMUILabel alloc] qmui_initWithFont:FONT(15) textColor:UIColorWhite];
        titleLab.numberOfLines = 0;
        titleLab.text = model.title;
        [scroll addSubview:titleLab];
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(10);
            make.right.mas_equalTo(-10);
            make.top.mas_equalTo(5);
        }];
        
        if ([model.title containsString:@"https://www.i4.cn/"]) {
            [Tools setUILabel:titleLab setDataArr:@[@"https://www.i4.cn/"] setColorArr:@[UIColorRed] setFontArr:@[FONT(15)]];
        }
    }
    
    // page
    CHIPageControlFresno *pageControl = [[CHIPageControlFresno alloc] initWithFrame:CGRectZero];
    pageControl.numberOfPages = items.count;
    pageControl.radius = 6;
    pageControl.borderWidth = 1;
    pageControl.currentPageTintColor = BlueColor;
    pageControl.tintColor = GreenColor;
    [self.view addSubview:pageControl];
    [pageControl mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.bottom.mas_equalTo(-20);
        make.height.mas_equalTo(30);
    }];
    self.pageControl = pageControl;
}

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

#pragma mark - UIScrollViewDelegate
- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    
    if (scrollView == self.scrollView) {
        double progress = scrollView.contentOffset.x/scrollView.width;
        [self.pageControl setProgress:progress];
    }
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    
    if (scrollView == self.scrollView) {
        NSInteger currentPage = scrollView.contentOffset.x/scrollView.width;
        
        if (currentPage != self.currentPage) {
            self.currentPage = currentPage;
            
            for (id view in scrollView.subviews) {
                
                if ([view isKindOfClass:UIScrollView.class]) {
                    UIScrollView *scroll = (UIScrollView *)view;
                    if (scroll.zoomScale != 1.0) {
                        [scroll setZoomScale:1.0];
                    }
                }
            }
        }
    }
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    for (UIView *page in self.scrollView.subviews) {
        if (![page isKindOfClass:UIScrollView.class] || page == self.scrollView) continue;
        UIScrollView *scroll = (UIScrollView *)page;
        if (scroll.zoomScale != 1.0) continue;
        for (UIView *subview in scroll.subviews) {
            if ([subview isKindOfClass:UIImageView.class]) {
                subview.frame = scroll.bounds;
            }
        }
        scroll.contentSize = scroll.bounds.size;
    }
}

- (UIView *)viewForZoomingInScrollView:(UIScrollView *)scrollView{

    if (scrollView != self.scrollView) {
        for (id view in scrollView.subviews){
            
            if ([view isKindOfClass:UIImageView.class]) {
                UIImageView *imageView = (UIImageView *)view;
                return imageView;
                break;
            }
        }
    }
    
    return nil;
}

- (void)scrollViewDidZoom:(UIScrollView *)scrollView {
    
    if (scrollView != self.scrollView) {
        for (id view in scrollView.subviews){
            
            if ([view isKindOfClass:UIImageView.class]) {
                UIImageView *imageView = (UIImageView *)view;
                CGFloat offsetX = MAX((scrollView.bounds.size.width - scrollView.contentInset.left - scrollView.contentInset.right - scrollView.contentSize.width) * 0.5, 0.0);
                CGFloat offsetY = MAX((scrollView.bounds.size.height - scrollView.contentInset.top - scrollView.contentInset.bottom - scrollView.contentSize.height) * 0.5, 0.0);
                
                imageView.center = CGPointMake(scrollView.contentSize.width * 0.5 + offsetX,
                                               scrollView.contentSize.height * 0.5 + offsetY);
                break;
            }
        }
    }
}

@end


@implementation FBTutorialItemModel

@end
