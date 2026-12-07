Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630817;
	b=OmJUt3Lfx1lkwKsH2SYHDkCQsikRqjobkJt/m6C71c7jy1GMLdsNDKIaHpd9F2Bhqkvv
	 2PLnkNP/aPuqeh3dagIbqmVLolEbPw4EDWiB8yOL6cXYuz3ecoKl5OOqVkJeP5DRflb+Z
	 PqmUbHlWWcEveFdMsvZQi9a2YmN+Iy8WsnsFYZWqQ7OdwL7k2wfU1ecksnydqFCkZYnsh
	 p4RISmyi8ChcMIJFUth+tT6TKZ3SXCN+Dl0hM/QSp/CZO+ZRLsaqvrsxb0wIpIzpabDrC
	 QIFVH+9fSVVFSkZ0lVNIwi710S88dNl0rNYNrHOjcxiESDx7JjIaWaVHP8yR6D898lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630817;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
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
	bh=7y/Y5kSuGqZTfdsZ56SVJLtOChHr8cFsZN703Kpq/kY=;
	b=NUU6AOkVG9EQCMAJ4hguZ+yJ+DKgbGpGB8FThtCEYn8sSgrSMKYycjugWNaVw8oU6su+
	 GofgUVGPwF51v5e8FYfEr9Ah1QB/HNl5mVk1va4pQNVM868X1b2rwnV1XavDtpX+jA8UL
	 6tXI12nkM6qDdlaI052ANXVzOIgXwtGh7Zn4ZukSPTIE9gh+DD28b8qSvLiNZnLhR29VX
	 H0EozlSGqtdACwte0+QwIqKronwdfiY5x8xS02dCWYlwAIvp8gBu1fi5GjzH5Rb5LP74W
	 vlPGn9aBcrMbcIzsiTc6YohIJQ+ymFflYwbIQ/q14IotXFxKArpWzu0lu6IMbo2Qx3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=XVg6Tazu;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=h2z02rjq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DDED606A31D;
	Mon,  7 Dec 2026 08:06:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DDED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=XVg6Tazu;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=h2z02rjq
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796630816; x=1828166816;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=7y/Y5kSuGqZTfdsZ56SVJLtOChHr8cFsZN703Kpq/kY=;
  b=XVg6TazulC50ua4nSKU6ykXEfcaRDZ8KaVgyOJsvHGHfZzBhPie3RFtj
   yS/EiJx12d5MAuXp7M2LYKBs75JSvUz++ztGZrx3NlU8ppzQZIgLJTX3m
   yHW1X7ix3optQay2O7pSmebaKKcURs92oHIdGaedsnwLejQqc0KUqi2JY
   Kssxr8N399FATp1K4G1XJ/r/fAuWCgDtRcYgzNBxueK75ROGonKMZZrJr
   ZNaXCyAxU25K3sD3/TrkODcuKWTjZ67e4pfTyHIxi73j+ZvYtjo8n15ui
   umyUZetYbDvcNvZ/BsJGl65LCQ62OG/gZlIqoIJ7Y2mgGRYa1s0lgS4Nv
   w==;
X-CSE-ConnectionGUID: qcYDNzW4QTKvpvb6C2NxKQ==
X-CSE-MsgGUID: i9rqax5MSSCURbCB931tuw==
X-IronPort-AV: E=Sophos;i="6.29,83,1794844800"; 
   d="scan'208";a="162631577"
Received: from mail-westcentralusazon11013036.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.36])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 16:06:50 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cDEjW96VGz1zCLaf9w/7zFUY3vLZTaZYrvmWY8SeoqPWCp2p7AItiT0k6r73034jRnncE2Ec1e5GxYrtplaolJm7VlhExG+JbM/K5xRls64eVPdtXBociVwZ69MCJbzeu2q+uDWWl7BJz4XKyc382hfH7j4R+o2T/BbUpHPs1nKNxmmhxmHULRFNigecw/RLtsw7YN5kd1tKEvsYABTcgjyJ9JKTs2ZKWB1N6jpXfhKcG0aIjiqozeZZzI/n1qzj08vsMKtTjs6TFKOM9jcLv5pdOhj+detIESiNv5CPMsA5aquImjcTlpt/bp4K6UJaWhl/DMihAq6Zq8KCi0B6gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7y/Y5kSuGqZTfdsZ56SVJLtOChHr8cFsZN703Kpq/kY=;
 b=UUExoIAcqTJkkz4QMbeFbbGn4MP90bteXSeh79EW7XLuZ0+p0LWXHLc89sUnZ+r32fldBEuSmAK1s+CMvayce9twjWPSkK7us6P5r5XwkteUZPJIMLLNEetm4FWsrUmtPk6LugkDHCnVGSuxxkUSpsVk6uL/noRDXQjSNfl9p7piH9JCXE10TJWO8hNOX5Y2NQaawK5/dY/x08++kRRJIBXgVRu+M3r01PG6OTeTTUN6aC2adqDK/oXK4awLjgicTTXp5z3ATuatSX1SDZGrJb33/u3AEIfQYAMGS3osEKwkKr3eUUSTfMxn9k3NoW1W/nRHE3BIHBQWJvURjyjWoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7y/Y5kSuGqZTfdsZ56SVJLtOChHr8cFsZN703Kpq/kY=;
 b=h2z02rjqdj+nfmR2TYplKECGZYErzlgLFCqcs5w1HgPkJQkkKc+owF0bfLYmf4ep2ouYhPfoXqJEcXRG4wVU00u3DzLPQd5USna+1dH4TK+OIYg2jzk8VxAICFBeVbigna2hr3LtsRmN2T9TukAD7hekoRUUmVIYZCV+xXpMSoA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by SJ0PR04MB180199.namprd04.prod.outlook.com (2603:10b6:a03:2cf::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:06:48 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:06:48 +0000
Message-ID: <9c8816c8-fcbd-4d1d-b78d-93c17bdb0d9d@wdc.com>
Date: Mon, 7 Dec 2026 09:06:43 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] btrfs: clear BTRFS_ORDERED_TRUNCATED on
 non-truncated split head
To: Ziheng Wei <zihengw03@163.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>, Christoph Hellwig <hch@lst.de>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <e7b96c5c-aeef-4168-9dfa-a912326706cf@wdc.com>
 <20261205071730.77541-1-zihengw03@163.com>
 <20261205071730.77541-2-zihengw03@163.com>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261205071730.77541-2-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0103.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9c::13) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|SJ0PR04MB180199:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c8010e8-a6df-45f1-fcfc-08df54390acf
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|19092799006|23010399003|376014|1800799024|10070799003|11063799006|4143699003|22082099003|18002099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	M8FUZtoxFtB9nWyRhUAWQTUyPB7rCrHTmPRiFwBTrWPUZfBfhuqv8QxxHB6M5oGYOZJKm4jTk6QrHyZgK+D4NbxtEM3l0K2qo1VCRiEV7dvJwDTR18mnYp9qW91yR1NMTrolVW41zws+wfWFgZ5oODCmCC17wGJof6kpposvsqpjJNjX/9T+8xVgUdCp+Z3WodzGIAPZ+79Q0VLX3dzU7rpjbosiKqstN69+JCjPHqmgmfi+RBbBwCs0i4JTW3fCsfxiw11frc3tf/BAgtgADGTF9bI0s1T6dSVEkMQfeLkLd/XF80wYE460Yxokm2X9WNVwW0GW1lkQSH5OL+kd6WKtpottExaTrjVO3q32pbzRQkyzw9KEc2H5nNGVL4Dw0luVYmVh2k7NQt5ETgXRc59rUqce4b8cWDhnkuESlbj5VPW3DjLHUbJ6LJd/3c7r8bfEsDTCI9W6dk68KYKpopNY0ZyuBO5MHg6245MXwQcMTPxwHCLAv+oCwG+SurspueK1J7uTPqeKfu7OScrOzdh3BUxyV04QovKei5OmBpkcfhRT0gl5jQBmeRoBDMpyQR40xTxUaBzWDDaNqBssEGhDKNtT3kp3Y1RxPsH6IYrYKuilYmBgMybkVGDYzMznb05nzYZq0LxV6R/iRbAAQ1pNGTdnYFOZUwURb4F/H4k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(23010399003)(376014)(1800799024)(10070799003)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Nk1BeGZBSnZsRXI5OHErWWgxczBZS0pNcHdCYWc2TEQ1Mm0vb3daL0QwN0RB?=
 =?utf-8?B?Y28ySGVTRVlFZmNEQ0VYWDZtRmJlWXhLbW5JNVh4bXNpM3JSQ0Jka1V4UWwx?=
 =?utf-8?B?c2ZVcGRqeG54cmNudW0vWGNGc0cxV0xmR2pMbVg5MERzT3UrbWtOcWxBSzNE?=
 =?utf-8?B?YzRGdkRqbUFLZGJrdVRWTlBIMUtwNVNkUTJEV29id1ZpR0FUVEs2Ukh0cDAy?=
 =?utf-8?B?R1A4NDVibWhRK3djUkw1cyswU1EvV2c0VmlRdWdqZVdSS2JnT1BocFVDQlF5?=
 =?utf-8?B?VTJiWnFYSElyZDFwYlE4T3RvL3FoT05xUVhXMEc2Nk9YNjZpYURtUkdhTFhN?=
 =?utf-8?B?bXFmaG5TSUhHdnhsczllQkdqRlBtV3hrSzY2c2NOY2hSb2ZONVF3ekxoWVNt?=
 =?utf-8?B?NXU3Wm1MVEhkV29TK3JJVUpibjNFY2FONzY0MnA3ZnNkNGxTV3pBUTZUUlA1?=
 =?utf-8?B?RUd4eFVYZGFmQXBQL0U2cDRJdFh6OC9DSWJsa1NhcUhEcjRES0NtUFU1dFhk?=
 =?utf-8?B?TW51eCt1YktRTFYza0o0aGJJaWRWZjdOSzlYb01ybWZOTFM0d2pnSWFOalZS?=
 =?utf-8?B?VHF5dEZ2V0dTcVJSbStmS29KMEN0RFFlWDA1aGE3N3hKeTJUQUhJS2kvbDFl?=
 =?utf-8?B?V3VIajBXbWtKY3Z0TEtpZXVDSllOT2FtTU1JYnlyRit6RnUzL0l4blRHTHRH?=
 =?utf-8?B?Qi9qMUhqaGtUWWttcmJRbXhFWWd5MG52am40UFN3Mzh4RUNUakpSMGdiS2I3?=
 =?utf-8?B?NFdzTjlmZmdQRWRsMVhJc0xzeWJHR2xYTk5Nc201V3UzYU10aG9QQmhuK1dy?=
 =?utf-8?B?VXRaOTJHUVY2SjBkRVRTMXgxUVI3SjY5d01IVHE3MXQwaU9lOXJtb2Z6Mi8r?=
 =?utf-8?B?aW5MdjUydUFlRkc5VGMxMVVJRzBtTW8vYmNMMkxnRU13bTI0TnM1T2Eybjh6?=
 =?utf-8?B?RXZEZjFtelY0aThDVDdOcGFKc2VITlZObXBVaU96Y1p4dlZKZldUQnpsZXIv?=
 =?utf-8?B?bWJoOVdObGdJdGZFQkpFZVJGcDNTMVJrVmxrUlkxZGNvY0VUVzBTd3FrMTNi?=
 =?utf-8?B?WW11b000UndxTHJ2bEdBRDAzeVp0T0tySFRYTUtqYmRVWlhRK0pYQ1g4Z2Ur?=
 =?utf-8?B?ajU1cDUzOFB3UXhzbFRqcW81M1h5MXY5Rkh4UTNXMEI0YWwrVERCZzUrOXVs?=
 =?utf-8?B?OTJmQ3JmUHltVlowTC9wVXQyMmtyb3pQN2RnWm9IeW5KU0tZNkg5MnVDcjhy?=
 =?utf-8?B?Yld1Zk55V0RaaDZtSWVPUkZ0Tm1xQ28vQjJ4K1c4N2luYjFIa2VGSnVBdnVZ?=
 =?utf-8?B?bk41YUFacWxVVWZwdGVUYXlpdWhsMll3REk2dWErcytzYXo1c000cGtBSUNw?=
 =?utf-8?B?bmRwdDFBSHF6dC9wM0xBZTlHOWJEQkh3dDhJKzhqRERzWFVQTVF5dk9qMHJB?=
 =?utf-8?B?RXc2RTVEU21iSzJKU1dYMUlTTnZrMmc1blZ0R3VHSEx0SU5KdmVvZGpHMCsw?=
 =?utf-8?B?MU1ITGdNTVpJcjRrS0h6bHlGWUVRRnl2TFFlSEprcmFua3NQSC81dWNQREtV?=
 =?utf-8?B?VnlFTWtiRVBac0pwN2diRXB4R0NlU0M0M2dPRDVrM1o1cmNMcHJFY1NQWThi?=
 =?utf-8?B?Mnlnd0FHL1JEWFl1Zlg1KzNOTWZjZzdMTTA5algvY3FNc2dGM00rUXlWTnZH?=
 =?utf-8?B?c01lVW8vcW9WbTEzdzFmdGpkTUM2cW5mY0pvUzJyU2owazNvb0dPZlVUWUp4?=
 =?utf-8?B?Vk4vWkFFTmMySnE2UUFPNk9DOG9QQ24xWmx3Zk90b05mSmZTNi8zQ2FUbi8r?=
 =?utf-8?B?Y0lXMkRtTU5FYmN1RE9FaHlBTDRzSTE5L0QweFN6RmZncjVTa3hSWXhWK2Nz?=
 =?utf-8?B?QlBEYVJ4TkhoVkpOcnJlZzU4QlQ5RjVBNFZkc29qdVMvVmFVRTI5VW5xTllV?=
 =?utf-8?B?NVVQU0hZWVgyOHMvbUQzVmlod0ZNdzdubVdrVW13TWVGNlU5UHRKbzVHd2h6?=
 =?utf-8?B?akIxc1M4NkdGRHNzY1o0NnNJdmRxTXVjclhrTzN0QVd0Sk54NUlISU9UdUNR?=
 =?utf-8?B?TUpzOVNVdjRUK3hMYzFZSW1hL0t1eHVVOW93WVNSNkxIcndNSnFUSGEyd3ZE?=
 =?utf-8?B?blg1RmljOUlkN0NxSVFJMTZ3QnJzNUVSM3BETnNqMVFZYzlaRFpZNGlGUWwz?=
 =?utf-8?B?UUNMcE1kRTRpaXh3bWFLN2Q5NlMxZ0hla3N6aVVWVW96OWRIUEdEMkZ0QTls?=
 =?utf-8?B?eDNuK0FBbHYwajMyNFYzR2dMWk85dnNGaEErOG1JSysxc3dmMXFqM3hrQTNE?=
 =?utf-8?B?RFdKMlEyRjB3UFdZdXhWblZ6eWl4a2psNkhGY3ZvUExsMGY2dmdrK0F2eHZU?=
 =?utf-8?Q?82JFR1ylKrYiZQpXF09zKsgbssXKAzukbVnNZp8HHkZfA?=
X-MS-Exchange-AntiSpam-MessageData-1: OgZQNU1pHX1+3ifXZ+YRieR2WBpwK/UcHHk=
X-Exchange-RoutingPolicyChecked:
	d0UQm/Y/0zqBMLpJhGryPUSGNfvH5gLYaMnzqqM9TQmg+/DYAo84JtShTdbGf/bCktm4JeVN9NjN02hQ1mPKEfBDbiX8zK5vO4ZQ8SqH71lQN569w4yCfmY05sDu/fqnICFIvTf72IM8ehPYLSrTNQYsoBZdWP58L3Bt6RQ2msw2cTMcXhbkQ6c8wYHIm3kvtj4j28lR0KhGb5+Qdt/bUKn4s86Idzk8r73GbQnW0PacTPQY8g/3N7MRwj3QNm8aX+hOaw94HqyZBRR1iSoNhB05om4aXyAGPJXIyyuOGE6NxLgR+2uGJrnSP7AvIGqlOZx7prQeXWbPmqxqH65HGQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	geay1JJ8TJagOendGm8BS15Q9pCKOdddvF7lxWDDC4bpgan4P9CRxaCeBJkyYbZZPV+sXAgUyNp3vRvJe/eo8iJVC6TrVc9CibTe7IUDQ9k9qoALEDPZd32j/CrRBTymozAQ7C8WHv2+gUid6qVdLq2DktTeD5r0HkRXW0kZNc8fNqH5tb1ks0XeM7WeSQ2IhngDrchA9W6XIGFOkULt8DLE7Mcw31fOUpbGv2HKZmy57PZ4OKl6l4Hj235X2ltIu9Vu5TV5QKDDYioZSYUB2+Kvtu9CBNvfiuVUFO5dCbTNAsMDY30uteEK6aaR8jA8ErCMtla0Raim+NJ5OKyTh1tEW/Su6UXhdH95tXYeZ1lMK4CeKIxKmqDWaoxFJwsYUc3cT0Wov77hpEKjU4zMBwv00ON9jKpElMhy14NtFnRBQqM2Jgys75A0qWOyhO0u9M26P3valL8tgEkRSpZcgpMI5IygSd9OG80Gzm1jDO2IpAbzBhUKT9rZrnuOmKjCJbxbHnsAAm28B2hW1E3jInTFN/yMBbJDAyZrhWAT3h3vFmTCinCOu7mPrjN9DxPKoiTVFK6d5WnKx96NNCh8K8S2c3uU6d2a4HNw3TbYjIgM5iYmh26SuIqbzffpWyXf
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c8010e8-a6df-45f1-fcfc-08df54390acf
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:06:48.4484
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9zVlWw4Sso78uFk2D/RAZwscXjaa288DY4exzCLIo52/2wsfKKe/pg2V2670ddGRlGQ3wp1wfY5Mdz9HgfhvA0fGbdV0fEUvU8Vyiab6cl8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR04MB180199

On 05.12.26 08:17, Ziheng Wei wrote:
> When ordered->truncated_len > len, the split-off head [file_offset,
> file_offset + len) is completely before the truncation offset, yet
> BTRFS_ORDERED_TRUNCATED was left set on new with new->truncated_len
> still equal to (u64)-1.

This paragraph doesn't parse in my head sorry. Maybe s/completely/completed?
