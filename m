Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797588132;
	b=FhSpfbZC2o2o02aW3HwudgSycCzomleQ0DYuj6Le+PQNKtV5iqF9ATxJyKL+OGnZXZRP
	 hqZlp9LKjjb/JzpEnc51Pd73U/3Mo2f8kZm19f2bpWoiBv5oxGD70F+jRCm3y5llS/Etj
	 dTTz6WHJAyzbK48sXTxQqE66H3Chq9BSQePfUqX5VadSKT21rBCOnUPyY8pdgkXCA4AlI
	 7mOZnScugVmJajHJZ70Fn6eTkdY6p1NjnPq4XIn7meiv9/TOAiqgwqjxsQjO8iXzmcVee
	 mBBGYPkyfW7MuzAU859XoXQuJa4EznQ5iXxl2f27b0sFD2pUQo+NAbatO/7mXRT6lCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=qys7jncVfi7J5CycJoA5PN8D7XFpyZ/htiArOhblhX8=;
	b=ZNbFdRsy331wJ6mpobAgEN98V39FMN8t2i+e/i5r8gst2uMLIfZFCywj1IMkvwgqRbkS
	 YOKLl1Ha3Q/Rx/G7dWVfqS1xKQiKGk4LKllGN2ZLzwtGiGoLr8iWGAbeTBL8j4WJkNHU2
	 UdCZMhkAFXVf9bLW/woL3bnYKGCtIHKDggELomXdeqGb7IxwaEhSp7CLIwbez+DYTkzUE
	 EWG+ysKnT88yfeuDkvOKFLUxihm2ZhNYSWlg65ud/73j156nIR/ISbmk1PUqWA2/2dZ/D
	 kAu3rPb9zWHS4uHlhYtnvK84xAzH5FmI41ccsQYbnng1w9Bnsfuk04PJ5elRlNke4yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=dFwY7OGD;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=DEIxddGY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D230606A680
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 10:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D230606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=dFwY7OGD;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=DEIxddGY
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797588140; x=1829124140;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=zPdTQc7YV1ShwEmVFKmmU8p0DhY4Kj/3KDG/5MPKEsw=;
  b=dFwY7OGDoF5i5dp/rrVpRYnSv1aJVx4NWh48Gm+vQ2Y6HxKdwhHdNHxj
   ao6jaR2GCecmxp9IUwHKgiEkaAeiOUTlPBkC/nyVgRzrfLdw+6vUN/rVd
   cgshjN1wFNJXcA8RMr3CKwDWfKRTo0c0KIUAmPQEFJSCPRJ5y6YwlGObr
   qZu1ucDBeACI4ucm4z9kawhbweCseyzJc7FZSX1vu6pngkojOl9QVDUXH
   TXtOzoiEkLawUZ173ra4F8uNmHExj16a4Chw/TegHdLwe5FJbLCLnkx7D
   EecgxiGM9H6O3t4ttsECWaLcS4P+A4yk1v8ColEE7oGCUM0nfDNxFAT8X
   A==;
X-CSE-ConnectionGUID: dlhpT1RVSW6lSam1qCb+og==
X-CSE-MsgGUID: 4hbGGc0aSUmeB6wuYu/Uog==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="164685723"
Received: from mail-westusazon11012048.outbound.protection.outlook.com (HELO SJ2PR03CU001.outbound.protection.outlook.com) ([52.101.43.48])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 18 Dec 2026 18:02:14 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FaVQPB6b73E8jWnV7WRrY3oHafaGabrYU6VRrWLtduGuy0SbQfUOZX1vhAfUpSi8l9pdnmGU4y3UHL4CeDIIdyoaaQrpjr2Q5wLVxuESPfHt1h/B+QScqNsvZNYJ08lbPQp/nOvzEs4SwaZ3bAzUUJ7+EJnXg0wgtSniix27ncx953XOLfEoN5cIlYQVgXKsrKVVLr41Bie5bCZzuzmoRCU1Kt55rPi5GTJ3z4SEg0vw6lWxnZtuyzcdRs/PcrU9KhFW40Km8ABBHxKC6d2RkiALBf1+mkydJhPkFVO0ES9/V5z+3TgE1xt/d/CDNGp2ydz4mxgSuG9yQLOTYvxeow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qys7jncVfi7J5CycJoA5PN8D7XFpyZ/htiArOhblhX8=;
 b=W1vGFV54VSTOhh0jkozbSVvfN/DykrYUs12mRh2kS9ZXiCU/h2+r0ClJUjfvvt7eHcqfYUKg/RFPBaZj+UGuIgHjEXOuS8v3UFBo21jp99ZgpvGvDHGZoRD0+drbbLDRcSEUy6JY5WlLNZouK5PBmwA1NpD/0tSI7Sy2AKO/70mlrWamlt88UAizCB8YeZquZtJ6NTwwpos7ABFB9e58ky0Xiz62ERwGWkvqBN5ynmJS9MoAN407x50hULVaFAMLRZbjYmZvkW420ny0T0lzOTDmIdoajdVlqe5g60sE5BK04dOipUrAE3uOLw4jYKNCC1Z2hAp1uPU/4RnKJ5DWGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qys7jncVfi7J5CycJoA5PN8D7XFpyZ/htiArOhblhX8=;
 b=DEIxddGYTvAtmJtiBbiTWgE6kCN1A+hQmhSBQQcBRwmFUVx6NswK1gzglYgdcOXKeABSZnVT7pjNyGHmk/Tyo8tSrWdM9CxP+LVqd1m+QxD9qT35hGB+L5Ob7rK4hlOO/16rEnPOc3EfQxVuVR0b3MAX6Y6x9yoiJ3ucHM6/iQE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by PH8PR04MB994180.namprd04.prod.outlook.com (2603:10b6:510:70a::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 10:02:02 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 10:02:02 +0000
Message-ID: <496520a2-be81-4b49-b5ad-0273007250ef@wdc.com>
Date: Fri, 18 Dec 2026 11:01:57 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] btrfs: fix circular dependency between cleaner and
 delayed iputs
To: linux-btrfs@vger.kernel.org, Filipe Manana <fdmanana@suse.com>
Cc: David Sterba <dsterba@suse.com>, Naohiro Aota <naohiro.aota@wdc.com>,
 Josef Bacik <josef@toxicpanda.com>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, Qu Wenruo <wqu@suse.com>,
 Boris Burkov <boris@bur.io>
References: <20261216191822.1765189-1-johannes.thumshirn@wdc.com>
Content-Language: en-US
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261216191822.1765189-1-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0272.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e6::13) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|PH8PR04MB994180:EE_
X-MS-Office365-Filtering-Correlation-Id: 15085900-8a59-4a13-1bac-08df5cedf698
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|23010399003|376014|10070799003|366016|19092799006|1800799024|18002099003|22082099003|10067099003|261026121527099003|261009223027099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021135927099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
 aX6pGwbk/9vrakgbA5QAnENa9et+QwXCXZQM1Dr3vQAnKWVxlzM5RiNwJaLs3zIgy+M0Lg9MIPKfyCG7L7QYTdOqhj9uscNPd4/f2hhKtMHW+Mth+wIXvUBukW0xo8c6jME9sqxt0S2Ysivy9RmASwtTxfD2jSYqzmSYW09sJJgI+AM86GXuzYTznEmtwCD9QWvwHxe8tyvjGG/T6tLGhDuKS6GVDweMFmBX73GI/isx/EH+IN3HlqcRtForOcdYyO9JTC11QWE+CTY25bJwyyp+2DI+AweLActogM6e61IIAm7v8y7G8E8ak8mCTcNW0otjxMXxPh7w8fTYvUxxEt/Sg8Y7CtzYOVENsdJpeY8+o88SwG6FD6Aj2iRKfVf+khZdw6m4dncBqPecLzR3QVcqQ6E3sdUhcAT/VArTXIUKlLnHyckDkU2ipQ5f6/4Zx+Q5VLMWJTk4mtgCJuHSKYGH7eIO1oqE7EUoQiYG3QTF8mI2zysqtaJUXIixJ+zyBFv43RY7GRe5xksadD9n5fLoDtByVtRBzZ4rY6RfITuYQO9hDKujLl1smVxPfU0iWaI3klqTqdsdUqsVqnuPkXjmiexwcN9Eg5+F6C8Dk9o=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(10070799003)(366016)(19092799006)(1800799024)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009223027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021135927099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?OElVVm02UklQU3g0VU0xMnhndmlhaGdzYkg1UDJlM1ZMajFRODhMVzBtYzYv?=
 =?utf-8?B?MFhSbXd4VWE2eTRySWJsdG45WWZ6U2ZnM0M0UktRMy85UDgvSnliL0NXY2ZU?=
 =?utf-8?B?enVtR1JHeDZIOGJPY2NHUXFYNy9FZWNIS3NlVnFsK1R1eVcyeU52d2dnSE9B?=
 =?utf-8?B?QjlqT3FIU2ZJY0JSdVFXRFJqYU5uVVJnM1YvMzAzRllycE9KVHRTWWFwa3k1?=
 =?utf-8?B?TTZCVWlOaG85ZEJPd1Zlb1YzUHNrSm9XdFhZZWlHQ005SkxsQ255RnoxaTUx?=
 =?utf-8?B?WkhDYytaZXh5Z01ORGhnSlFuNkZQeTdsaWpzVHU4UXYxRURiaTNTTGY0alVE?=
 =?utf-8?B?aTcyK2FzQ0N0eUh4M2ZHTkcrZ1h3MDUweFRsb3VNL00yNTdLMWU0Tm1xNFgv?=
 =?utf-8?B?TU5iZlhqNUtMWk5MS1FKdUtFVzBoVXpIRHR6TEVCYW9VREtab0pGY09Pc1N1?=
 =?utf-8?B?dzFzZU5NYTZHbEE5OGlzcWJWOGVSNmhrMVFpOURyRU1nc0FCbWhyMm9GU0xV?=
 =?utf-8?B?VzRxa1EwbUFVMzY1RXFxdlFWTk5xTTNJNVhabWUyUlVPWUNyeEZTUDBKRlhR?=
 =?utf-8?B?Q3pFMVdTZlM2QXNrbTF0U2xoWXRpRnoydzY2amc0Vng1NGdkcDhkT1dWbERY?=
 =?utf-8?B?KzYzeWNuNTBZL1RmSWRqUGZWOWdLdDNRck51cGdLb0RMVHZFNlhDNWt4MVI5?=
 =?utf-8?B?MStZWi95Q0JPMG4xZnc3dDV1SndMV2dKbTVOY2ZkTjc0d2JiWHV1VmRtT3Nw?=
 =?utf-8?B?Mk5JSmdDdWVCcVFBZkh6eFVUd01acVYwcy83Rjlxd21rRFYxQjVyVWYxWm9D?=
 =?utf-8?B?dEVaTHZXY0ZBOCs5TVZuSGJBWVpJM1lKYkxzNXlTZVhxcnBYS0htbndaTmdF?=
 =?utf-8?B?M3M2YWpleS8wU2doWVlFM3I3bHEvRzFMRDAvcXU5ZjRNcTBTQWRyVjBRUTRD?=
 =?utf-8?B?N080QWtSV3NTU1dERzhGM3kyNzN5enZYODJnSTdUZzJ4YTA2dDk1clBMVW0x?=
 =?utf-8?B?QzNQTDc5dFk4YUVNUk9xbElSNit3RHRrTE1KeHNrSk1rNkkra2FTN3ZIb0E1?=
 =?utf-8?B?KzhWZ0RtcnFDdGcwZ01vM1FOMEtOT2NZQXBWSWY0aTd3eGZNWFdudjNIbGlm?=
 =?utf-8?B?RDRHWWRkQTRjd0hPSDRSb3luT09VbXpkWmV0aTc3ckhsU28wUkhMZWtGMGpY?=
 =?utf-8?B?b1lFbTFFdGFDbHRERW5ybStMZlNFVEZCbDF0ZzN6SU13RjVRaDVZc05Zcmxu?=
 =?utf-8?B?azl4N3NnL1p5dmMvMDNPY2hvRm13WFNTNVJUVGhvWVVaNVB6RU5zUzJrR2Rv?=
 =?utf-8?B?eUlWTnhiNytsMmRDYXpwci9xYUxUdExOZzJkOG0yRVBhZGF2dDhhTnBNQVpP?=
 =?utf-8?B?dkgrTWtzN1VlVTBwaXg3RFU4N0k0MjdvbTZMZHR6VDdrMGJyekZyRkJYSVNM?=
 =?utf-8?B?YW84OGlhSkJRS1RJWFBUcHh5YzFoaC9ySEhaM3ppWFNMYW9qVnNRcnRjN0U3?=
 =?utf-8?B?QVlPSXVHTE5ITmxqajBybmJPMURwSTVIUnlmUHIrUUhWZ2ozOHh6MjRPQVFk?=
 =?utf-8?B?SHVpeENPT0x3MmRxYzBBMERWSk1BZnc4U3BXVWsvZnhxSU4xVVNNVWgzeVVq?=
 =?utf-8?B?VGYrRHJTemYvTDJpK0lEdXo3em5GR1k1bzFXdXF0SGhsbjZZRnIrR3dXc0pa?=
 =?utf-8?B?U3Rvc0UydkQxZFNIMk45cXFFNnBqNkYzaGVZMHBuaXpNSnUvcmxVR0FOMzY5?=
 =?utf-8?B?eXBXQ2gwczlWK3c4TlE1dVRlMVEwTk5ldXRVOExRc0ZScFd0T2VwRzdrZEt0?=
 =?utf-8?B?QTNUUFVDTkNJdVZEK0hkRE1OcEYrT3liS2V0NFZhNnVoSkJ6UWdlWi9KS1B2?=
 =?utf-8?B?eU1DT24zaGJQeXY5Vk9aSGhLejNFbzBvdnRNb240bGlIZStDNzJUeUQvbDBS?=
 =?utf-8?B?VTBPNGpqb2hKRzJmb1BSMkFJM1JMQUF5M1p1N1hMU2tuMFQ3cmU1NTBySFpV?=
 =?utf-8?B?WnRWc0dTdDlCM0ZoSkVmVFNFU3MzNERNRTY5UGJ0SnF3ZTJ0OTBYS1BRcUNG?=
 =?utf-8?B?TXR6Y3IwWVRvajIvNGlsRy92azBHOCtsWHJVNWtsR1RzSTNCcFJrelhLdDVn?=
 =?utf-8?B?b3FvR2ZWblpGY2NOeHVxUkRwVE5CTlZSNXQ3Mng5QWdrOXA3bTV3eWtkUXBK?=
 =?utf-8?B?Vzg1UUdwR2NBTjhoRVM3TXJnQjc0R3JacElsOFNkbXY2ajJvWVZOK3Jwek5Y?=
 =?utf-8?B?SXM1UEljcmtRd0FTaEhEb1pHYmNpcEtNMTJxL0svM3lBTFdKanZkb24xdUJY?=
 =?utf-8?B?WGVlTWgzb256N2srZUVkMzgwZjRCcWR2ejQ1WjVPQUtqVkNabU1tTmpxMnZx?=
 =?utf-8?Q?4336w9e3yP4WU/MQU0eRO8KoM6ly2xFNfTLzYTNCQrTNW?=
X-MS-Exchange-AntiSpam-MessageData-1: I/LvIMFDHHXsZ7FBdgLd1LNiAOM3sgvpP7k=
X-Exchange-RoutingPolicyChecked:
	iHFJNFwLC1IyZU+7GpDUO/sLnv2TTlq/oBKLQvxbtzDZZocwBXeMatnNhJMou3zhxkjUf5o9mgu06fk/DDyTG1AYgWhAJJkkQDwEjrZK05H5PDiXNWz0MgBQvcEqLcFCrAKcc8dfFdNo1PQBWbmAemGgHDxYSAdMjp/bPAhd7FfH+WPlUE2TTw625jOTwDni7BmzlpxRYttHkbQe/OsYia4vBDDJdqTi+Cv5/Kb/iGcjpKHOecYqTBXCxcW7i8xAHTvMrkcUvq204oYsEdXtf9eU/MECvTifmeALaEZ0I0JlJclnGGobALgHYhuRkCZlV3xhtXRQo41/nOjgrLsIxg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	6uWHSwnNvElzNGYJFoVko8Kghm/GiClR+U1UqVG5v+8ng/8JQwvpuPMHlofKxgL36tO5aVypi6tf1keKlbgNgfw+WAAK7u9dLBiOFwnGGMZphiF29pBFUQthJgjgIQPfWFFJ6N/D/NEJJiesP65waljBAfqYZictVtNJ5U3binGyS3yyUgtFNKPDCsMLCxyV2JIhi8RV53kcCiz8EnoIkn9ZzEz5UJ6OJIw9Fh7l3LfNbQtbNqONChe3WN1jaQ9iJGRdby/iUMjdedeoJvqgINGoysVM4rgFmsxgfeV6kBagM7UHJG8IOLwq7Ylcg7zQjUHM6AjBEjNBymFm5zv8a+fGcDS33E9hG3k7jusn+CXH6LmIyte4bJEyz3Oky4RGswGpdx2i6dgvbxwuPiMft5CQyspXCB/1EDbjfG9o/QQaO6tnj3tJVtzR+LH+sj+zIWBwbc5jYuSuATIssEW8NyGyvEoLZIm8l9mQ9t6Dygxu+gciWUhFoLbU8fk4Wl5HUIDI0exZryAUaW9PrGGbznppOnLwPcF+2QLXEP5uAC6O6kHsKFaR4Og0y4xU/nGgC/3kGCAq+Olnw/w3SobH1Q0HCH8NHtooeH8rYu/++i6YuA8HUGQ3ZPECa6xQGaUK
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15085900-8a59-4a13-1bac-08df5cedf698
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:02:02.6157
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ifJ8Q1Y8R3Dpk9O/rlBBRpshj23IX2PhzMYNQHpDMjisIxUzblyOoeicZiRhVbKnXPJflG0X3uR7kS/lK9mE1JHUNlpVq0Wl0ha1cSq7DYE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR04MB994180

On 12/16/26 8:18 PM, Johannes Thumshirn wrote:
> btrfs_wait_on_delayed_iputs() waits until nr_delayed_iputs drops to zero.
> That includes delayed iputs queued after the caller ran
> btrfs_run_delayed_iputs(), which are normally run by the cleaner.
>
> When the async metadata reclaim worker waits there in the
> RUN_DELAYED_IPUTS flush state while the cleaner waits for a metadata
> ticket in btrfs_delete_unused_bgs(), neither can make progress: the ticket
> can only be satisfied by the reclaim worker, and the newly queued iputs
> can only be run by the cleaner. Unmount then hangs parking the cleaner.
> Only umount is reported as hung, the reclaim worker and the cleaner sleep
> in TASK_KILLABLE. Seen with fstests generic/751 on zoned:
>
>    kworker/u80:10  btrfs_async_reclaim_metadata_space
>      btrfs_wait_on_delayed_iputs+0x1b2/0x2c0
>      flush_space+0x3e8/0x570
>      do_async_reclaim_metadata_space+0x11b/0x310
>    btrfs-cleaner
>      handle_reserve_ticket+0x26b/0x710
>      reserve_bytes+0x4ae/0xf70
>      btrfs_reserve_metadata_bytes+0x22/0x370
>      start_transaction+0x4f8/0x1580
>      btrfs_delete_unused_bgs+0xa4e/0x2110
>      cleaner_kthread+0x2f9/0x4a0
>    umount
>      kthread_park+0x105/0x180
>      close_ctree+0x10c/0xaa0
>
> Don't wait for delayed iputs in flush_space(). Running the ones queued at
> that moment is enough; iputs run by other tasks free their space later and
> the reclaim loop goes on with the next flush states. Waiting can also loop
> forever if new delayed iputs keep coming in.
>
> Suggested-by: Filipe Manana <fdmanana@suse.com>
> Fixes: 034f784d7cab ("btrfs: replace cleaner_delayed_iput_mutex with a waitqueue")
> Reported-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
>
There's feedback from Sashiko [1]. The race Sashiko describes is real, 
but (at least to me) it is not as trivial as it sounds in the Sashiko 
report and can be done as a later fix in my opinion.

Regarding the commit message update, that can be done when applying the 
commit.

[1] 
https://sashiko.dev/#/patchset/20261216191822.1765189-1-johannes.thumshirn%40wdc.com

