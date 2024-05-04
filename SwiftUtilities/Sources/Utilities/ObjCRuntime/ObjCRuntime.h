//
//  ObjCRuntime.h
//
//  Created by usagimaru on 2024/04/25.
//  Copyright © 2024 usagimaru.
//

#ifndef ObjCRuntime_h
#define ObjCRuntime_h

#import <Foundation/Foundation.h>

@interface _ObjCRuntime: NSObject

+ (void)runtime_load;
+ (void)runtime_initialize;

@end

@interface ObjCRuntime: _ObjCRuntime
@end


#endif /* ObjCRuntime_h */
