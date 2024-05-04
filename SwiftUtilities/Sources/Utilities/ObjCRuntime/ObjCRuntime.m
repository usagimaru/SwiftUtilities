//
//  ObjCRuntime.m
//
//  Created by usagimaru on 2024/04/25.
//  Copyright © 2024 usagimaru.
//

#import <Foundation/Foundation.h>
#import "ObjCRuntime.h"

@implementation _ObjCRuntime

+ (void)runtime_load {}
+ (void)runtime_initialize {}

@end

@implementation ObjCRuntime

+ (void)initialize
{
	[super initialize];
	[self runtime_initialize];
}

+ (void)load
{
	[super load];
	[self runtime_load];
}

@end
