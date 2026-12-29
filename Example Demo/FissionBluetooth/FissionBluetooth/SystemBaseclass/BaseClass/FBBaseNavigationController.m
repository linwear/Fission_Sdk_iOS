//
//  FBBaseNavigationController.m
//  FissionBluetooth
//
//  Created by 裂变智能 on 2023/1/5.
//

#import "FBBaseNavigationController.h"

@implementation FBBaseNavigationController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    FBBaseNavigationHeight.sharedInstance.height = self.navigationBar.height;
}

/*
 #pragma mark - Navigation
 
 // In a storyboard-based application, you will often want to do a little preparation before navigation
 - (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
 // Get the new view controller using [segue destinationViewController].
 // Pass the selected object to the new view controller.
 }
 */

@end


@implementation FBBaseNavigationHeight

+ (instancetype)sharedInstance
{
    static FBBaseNavigationHeight *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [FBBaseNavigationHeight new];
    });

    return instance;
}

@end
