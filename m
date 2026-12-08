Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796719909;
	b=Jpag4EyUIfrM9KMm8pG3N/KQFAxwAyK+426hmSygmZzYYRLAvgzgu0BiEcLZMv73bHgs
	 3RGivDkqO1Q9+8E6ztCRz30Ws+LkLO94YJlZRR+9sn2RCnb7duI2tph9HkK/8JXw6F8uN
	 5xAXlTsNC5BfUBhKFXCFTI0uFWnv3/ScxkPssY1cVb8q3s3ZeeAibkOYr8HHM+HSu9Sex
	 ONCYlc39YEs+RxA2foUFf3i5VMhN/ZzH0OXok4foU3NHfCMGUC+VjEfFcr8v329rzKuLy
	 wHcCznA9tbX/FhCGt9IaoWwb7j1bYRt9KHxpHhnIYURQWKPISZL1cWhURdXHKpJvraA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719909;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=Z+G2c0+l7n8627FswKbjIUkzJxJ9wbquEWNQSQO6wGE=;
	b=jnPqkg3qUt2fI1w0PouPhSSJgew2ryPGQz5WeZfEVd+aVWQ8HWfqaRVbJYbLtnF2/NfL
	 QdtqFWlRUQabe+24zc8P/UEFDhi8DCBtSYxHFsHfqmk+j5gzmH49kbWRgYsryaS64epUP
	 ifWg3r3I6gLVs/plA+K3EBQ8yNsnm26vPK1q15ej/tVnmhAejLVpzh0QWrZbm3YVtdNCW
	 Lrt7C0Q0UyIiUHdeyoOjtD/vJedN8rMYoeKjBR7rAikH98KKKtkSVeuzTPG82fd8D48pD
	 XsaMaKOXXuCgp5uKBINST39/xOPjmLSBac8g5zC3/0ahgZhC4jcfEkJ6Aae5HQjeVVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="N/x+bMQj";
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IW7PKcDZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7605E606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 08:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7605E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=N/x+bMQj;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IW7PKcDZ
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796719908; x=1828255908;
  h=content-transfer-encoding:subject:from:to:cc:in-reply-to:
   references:date:message-id:mime-version;
  bh=G0rBLzpWCUNV8ZUDAKpoeIMoXm+uYRe2We5HgGwTang=;
  b=N/x+bMQjNZIb7+woRNxGp7aKYND7s1Zi8FAOQVXcvN36jmYIh1VAiBNj
   KS61HOOsYr3lD9YPY0dV4Fe1odcagEZ3zBeb3Mfs3WTz2Z18OqnHqEuoE
   /PTBiYJZ6UNtfoU0idpeOyZLd63b2EJRzBxRnyM5niBZcdqujMNmyjU6x
   RbXy/pTkvSBYZxYhpioATeV381bttlo084yQNYch55tBaOlpoTIrhwbeg
   SAc92my8g9sl57JDcOW4rDSo+87zUthVVjAhSjmHVWdkQbrrtaKwVK7Ly
   wNuNt9sRTDFxcm78ecAiFAFROLxxyt2wgir2T3JatX/9z0wnnjnRZ/61x
   w==;
X-CSE-ConnectionGUID: 5d0vYsR3R5KdHBAhtNwz9Q==
X-CSE-MsgGUID: wZ9qYWlATPSnxQvCOdPadA==
X-IronPort-AV: E=Sophos;i="6.29,85,1794844800"; 
   d="scan'208";a="163756891"
Received: from mail-southcentralusazon11012015.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.15])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 08 Dec 2026 16:51:47 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rVTmXgNFL0xBYjAfS2nOVKdN99Ed4w+brnSH7RcebRAiP6zAvGRf67iLgs3Zv10HOU9wnCpxWEf8ihLz6Sfhdgw0YSvOsJWRd2xyUtJAzIyxW8RZTq7iSV9gV2Xy3udutlfREWbgXY1Unj82IqkIwkx0MAtTz/QgLggJnqK6Snnamk66ROFLbRVsicMVpDZelMtGo2GyXEXNg6caeSORC3JTnjrzvvReAHlwY+E3QSFXwBiObi6D4IrRa8jsZV1KV/Rlqqs8Nk041oSRTMH1GQ+YSyOiufujQJc27wMkhITv3FdIeKY1Qega9A7a/EwWr9O+ac0hi7F/DhhJB8nvVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z+G2c0+l7n8627FswKbjIUkzJxJ9wbquEWNQSQO6wGE=;
 b=xUN8fKtZjSsRujp+AeRjxr0mICsoQooQm8/J2fJFmxUNZI+3DUU1DUHLOA6h7C/hvNEzkPDluOlVa1GHyhL0resQ51VL6tQuztQ2pBWmT2EHbIhCunHktUMxsHlGSX4kw6b87MajGg1S+kvnIMwaZKwMhmzL0UBcblMAI13FE6pvGCHkNXAWW8n3UxhKDcQ3pDVnO5d3wz7AnvDEQvEjc8NfKGX+bjWdgQbnVi/f3LpGPGJhCLXhQU1/p2ngCV5hGFLfrIT9dGo6UlmFGY4gOFwSgavPaKBbKX066cULNV7upqjdcJ2bQHU/+FYIIQ6k951zenF4XKmz45eT+Ge71w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z+G2c0+l7n8627FswKbjIUkzJxJ9wbquEWNQSQO6wGE=;
 b=IW7PKcDZgnuZTIe5QO0WNDvvGSVF/SnpojT8KVn0ndO1H6UxFrHW23FXpBFJJKRxqLYt78bXJbkG9hhERktxR1ByTdPbfdkaklMC4+D/NIxsVKtYSJhw/0RIUORTIVswhlumVYYVNNRqi6Ek2333I7mu6m2t4MEyy7zTJ71DXJ0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by IA3PR04MB9087.namprd04.prod.outlook.com (2603:10b6:208:525::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:51:45 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:51:45 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/6] btrfs: check we log all the csums for an extent
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: fdmanana@kernel.org
Cc: linux-btrfs@vger.kernel.org
In-Reply-To: <cover.1796660253.git.fdmanana@suse.com>
References: <cover.1796650570.git.fdmanana@suse.com>
 <cover.1796660253.git.fdmanana@suse.com>
Date: Tue, 08 Dec 2026 09:51:30 +0100
Message-Id: <179671989098.2956362.4969170880918388131.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=514;
 i=johannes.thumshirn@wdc.com; h=from:subject:message-id;
 bh=G0rBLzpWCUNV8ZUDAKpoeIMoXm+uYRe2We5HgGwTang=;
 b=owGbwMvMwCV2ad4npfVdsu8YT6slMWSLH5UPvjI9YMdvb2edC3O+tLd4hB398LLcc3N8jERTz
 8Row+7fHaUsDGJcDLJiiizHQ233S5geYZ9y6LUZzBxWJpAhDFycAjCRF5qMDAudVpuw1xda+d4X
 EGuv7jxnx66unrV7m/wuFlf+/S3BGxkZtqpFBh1/e+jyUpt7aVa/M5nvZ86OCvsc9drq5DOFJBt
 mdgA=
X-Developer-Key: i=johannes.thumshirn@wdc.com; a=openpgp;
 fpr=EC389CABC2C4F25D8600D0D00393969D2D760850
X-ClientProxiedBy: FR4P281CA0086.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::13) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|IA3PR04MB9087:EE_
X-MS-Office365-Filtering-Correlation-Id: d343d23d-4773-48a8-c3a2-08df55087d04
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|366016|19092799006|376014|23010399003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	d4lOxdLNV481JTze0zpNKfkJE+KLjdSCPI7dzO9aoRuaS+e+FY+HFGTzI0T1k1qv9sYPAUbgOqpzPebdwp0j7ht3NepFad0+l7XwkMe3l9TrnIeEGHzsZgL7sz40ytOqY8S43dpr4p3F5BgYJ/5+q0M5FeNXggpDL4ENgvD/J3AO517SqxEVSQaps9HUTKkBVtftpx3NFI55xvghzMbRzPIBBkwOM87LGzlw5DUUCTtQNXv1HtdLm1COV3PIKeczt8GCoPNbYphHyprUL/DoMCJotZ1Jfr88DtH6IHE5iz8mu8u9uVV4XQDDa/qCT4nP+8/9NClgUy4Ue/DOzcGjYy7+AT7PbBTsR44k+6hjA1me9iyK7bGZ5JgsVGKAn9caHRF7rzbaViQvjKiLwx+naMXJpPJia9CdcBYmyItVVl+PnZEOZJx3By77ppnlWndLYyiFfSc2FZ8BQ7JhXT/+C370FtZq9DyH7lu/sFn49yxTCBNnmf//MxY45zGH+34pbF/Rp2p2Cu+rNOGs813QqMLPdfcUaYjV5IeOYMCejEY3DwKNOpie457vv5YieERxKKC7a9707fAE2dU0w4p85Es48TuKgrlzp/DsZ+9bTJq/PCp/YKcW/+NOde5qiaclKwrpCFo0NmuGxjuKQckE5ftON7cEXpEYrdxJHcGuZPs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(19092799006)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L25wMFloS1JKb1pVdCs1bVJRbERockJiL3VIek9JLzRMcjBLYTAxeElmUFg3?=
 =?utf-8?B?em1RaVozNGxtaWxiL1NYbWRIVER0YytPeTIwdlRFWG5VRHRKTEV5V1dxamFD?=
 =?utf-8?B?ZWwvWFVoeXA1Q3Zhdkt3N0E2aGtmOHhIQjZuRjl5Tmlkc0FuN29NbmFTRHNT?=
 =?utf-8?B?V0xXMjlYUFlSUkR3am9Ma29yRlhNbkxWNXc2Wk5YcXhrQlNNUXhGZE42T01X?=
 =?utf-8?B?RCttVFUxZG8rMmZxTHB5ZnEzWk9Za0N6Q1Npa1RRUFRtZkE2Y3NhRXllYnZ4?=
 =?utf-8?B?K3RXdVdTc2o3UlVhMnFXLzh4YWUxY0Zva2hlYVo5YnFXVzAvYTFRNXhqOUJp?=
 =?utf-8?B?c1gra1ZMWmlReW1ocXJWTHp5TGJKaEVmdk1mbEw2c05QVWhpZFBUcHVISE80?=
 =?utf-8?B?TndwRXFLSWdRM2c2QU91bVBEczM1cFl5aEpXQnNuaS9YRDYzcTE5Q3J4aEYy?=
 =?utf-8?B?bFQvTWxhM0ZxeWpSbTFWc3NZalUvS2xVR0Exb2I4U0dmeFlhRmN4YVErRVJo?=
 =?utf-8?B?cFVxMUlRUnZRMDZpZTVmMzJvc2syb1hFS1pkck1zdkptM2ZHZ1UwYUE1TnA5?=
 =?utf-8?B?REJXZSs4RjlTbEFRQytoaG80UUtzaVgrMm0ycTlmdGRkcmVvcThqbkhEUXBk?=
 =?utf-8?B?dEhHRzdtajJMa2xsNGxOSXF3eUEwc0RpbWdhakN5Y1c1Zm85R2hSZ2FRZVZR?=
 =?utf-8?B?aklCOFNRWmthai9ZNHdmQVhTUGhvQzdRb3MxY0VqRGtCRzJvK21Hd09JVHJW?=
 =?utf-8?B?MVBVUWxBdHdkRmZBZzRXUnNneC9xcDJodVpyYzV5bm13QktESkpITjVCSE9B?=
 =?utf-8?B?S3hpazZwajRld3lFU05nZUFRK0I0eHd5SlErcS81NysxNlZmcGNqNGJaQmc0?=
 =?utf-8?B?ZHdpdTNzU25pWDVUSjYyMTJBQTV4ajdEWVRVaXc1RklhYmZidnBMcjZ2Q1Nk?=
 =?utf-8?B?dEpCQnhzcWNJSVRVNFpwZUZBWEQ3bmNFTkMwYzlEU2Nid1JFYVd0UzNjN1Fs?=
 =?utf-8?B?Mzc4TEFZaGJBMFhmTHhBMkRUMEVTVys3NEZ2UEdKM01OT3doNmhZQWlLSUF0?=
 =?utf-8?B?ZFpwOFlSWkpnaExVZlRyd09UMlpTZG5mb1IwRnIyQjl3NjVXcm9yajJTMVZH?=
 =?utf-8?B?TCtkWnYzN3ErOUptL0ZscENkcGs5YlAvbHhONTBiVVFvNmFOWWJnL3ZOQXEx?=
 =?utf-8?B?UnhLQ0lCSmYxUkZnNzh2MUViOUdabDYyMnBCc3JvbEVKYXhjckh0aWs1Y2VH?=
 =?utf-8?B?cG4reVJDUGxoMDNzWnR6OXY2RERpOTVrVFNjaGpsTDZHam85NzBCbmQyNWZt?=
 =?utf-8?B?UWF5VVY1UmJXNjl3ODRQcTJiVFFib1ZQZC83SksyZ0VrY2pLbDNSenl3RmJX?=
 =?utf-8?B?ejlseEJvbFRESUlDOEVmbjVjSlozU3hpTm1uVzJYL2p4a3JVeTE3eTJxamY1?=
 =?utf-8?B?TmNwN1BlWGJxRXE1T2huNGZ6bEFlbG5HOFNMVmlkV3JIdWdoMW4zWnQ0NUhP?=
 =?utf-8?B?MzQzVURJeTc3T2VMWTh0WVhpdXo4cUJpNE9YdUpYQUIvMGpKSGZzY2g0L3Yy?=
 =?utf-8?B?d1o0MmFPRG1WT0luOXdDZytSVUJUcGhCRXVMb1dwSnJaUG1xS2pyVGwyelU2?=
 =?utf-8?B?OVo4enJwcXVxZ0UrZjEwbFQ2NTFOTnZhc1JUWWNJaHBIN0x6Rk1kOG9qdHZy?=
 =?utf-8?B?ZDVFeFZ3cVptZzB2STNZdTBheGp2UklHMkpDY0d2Ym1GQ3J0NXB6M2luYk8x?=
 =?utf-8?B?ZS9pcDVEWjBXZjZYLy9kSG93OTF2cmVNMSt2c1lmU2FoQ3N2bGo3RXhCRnhU?=
 =?utf-8?B?aVRYMmRRSUtEcHFxOFE3NGI3eTFqTXQ1OGZxSkdtQm12Snk0cEduY2JQQjVv?=
 =?utf-8?B?VUh1Sm1DdTNVc2w0emdyaTFBaW1pY3FUVXAxSVpYTHQza2lFdEt0MGdtU01V?=
 =?utf-8?B?eHArWnhleVVCTTN4a3QxRXBVTkgyMWVJUG1ubzhNVEJtWmNvOHpCdFdZc0dp?=
 =?utf-8?B?TlBMZDZ3WDhQa1RtMXpXSGxwc3hEUklHZDBxdGU4SGh4SzNWUnB3OG1sbk5r?=
 =?utf-8?B?RDRaayt4bU1mWGRvN0tKbnBvNnBLK285SEgxWWpwbmlqN3BPWDNkSDZERWsz?=
 =?utf-8?B?cE8wT05KaS8xUUkyZ084Q2ZwL1NPd2dydEl1a01ibW5PSzVUMk9jSldCejVP?=
 =?utf-8?B?Z08xL0xyWUJqREtlY2dwdldEN2ovM05BQWY3SG53V3VDUXlLRDdVdUhCMDlp?=
 =?utf-8?B?Znh2K243ZVdNeENrZ0dkcHlVREhLakJOY3EreTE4b0JFM09Db01TRi9MUHhG?=
 =?utf-8?B?VFVNOElMbXVpWDk2bzFTc0d0RnVaYXFPbWdWb2VHMmlTSUZaM3ZOT2FzUzBs?=
 =?utf-8?Q?ftHkawej7tLNh8aSOfiJYJsQWQOhB0Pk/DFB5+rah67ud?=
X-MS-Exchange-AntiSpam-MessageData-1: 1UXhOVTCGM4cjUxfUxwtIMcOJxf44tz2rpQ=
X-Exchange-RoutingPolicyChecked:
	enaEy9Zn2T0G9G+jzmFYzuhNgxwBkTVgmuwV2SVoNaM4uA2UcLjmkd2t30dGr7AL5GDYVncxYhq89f0PN30HxBsJZMxZdFgUnSYmsBaBGXX2kfub3bS127t95H7CBCKJFpGr7Y3RZFZAQ2W+NzVpZdwJgn82sKRTgSj+u6ZPfJ19wYza9lhOL8XWQDqkwGWYpCZ4fTzpU4hHcapIfXL43gLqTKsxIvRJGSxpmzgGA9shy2O7R9GE2lnuRNX3FEbmdBjg6Zl77bhrslYaWYGRKztngK/ZwvADCJkCdwpooUK0jIibjVhPyuickrkXJXK0T47t8CZvSc1ot0jSEta2rw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	E/4Ibnpbiq2enXcvMIuUezonDpvVzAfu4hAsaI608foRXvuWnk3wQEBeTp6e5cduOTNylmRRIDsvEURuo8IzXXCQLoIcFLsJ8c9AVFC/MHBz/JBsHoAMoMujfJgjFDvXfrC7JIdho8nAybRVj9mxUgbU+iH9COiGeNiF3Dcf11x+cPYakmRFSMNcoq06QXUq0iUdNzbWKb3PlHec2XgNxWNNehILJ+h6T/KxtPeNePrgm3z1OWRLlZ+7UXeua8Zdb300QO+Bo+nzkS6wVnX6otSAJlQ9EjBBRvACLa/yHYPhHdzwILR/Thkk24FjKHJkhucziypnjmBQAxB1fmfzr6l2bjC6VzobhJn0eHpfU942388Ycp8SAu98b8xoBglRgI++C5J2V+QLoWXFxUC/G3pNVY/g95df44VNtjqxaKhtCzg50+LclSdelX3r5goxUHZsNR4XnZT5yq/qGKhZcKu58BhX5AJCXYj0VPcHumBMe4ID9jwXTVx/A8pDdv0HSkv3JMOvr3pcsWLnHntvE8vK8UAMSpyTGEePlG2lVsBnfrAXgvuW2QYh66GGpNaSqupLTpqoV2tH4Q869AmvO3okjDjPHbn1yq2YwKPp0Eo9Z5cHGRTspuB+I2tCA48l
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d343d23d-4773-48a8-c3a2-08df55087d04
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:51:45.6896
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FxOwgdl05eLyIZ9SXNmEKBDH9qcIVp6S0LRjxdBd6jSIcK2uCf0cIAndwOJDEUGWl0rtPaLtI2xoSdS2+1zRMTSkVwNTbVoyXnJXyufHYHE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR04MB9087

On Mon, 07 Dec 2026 16:18:58 +0000, fdmanana@kernel.org <fdmanana@kernel.org> wrote:
> btrfs: check we log all the csums for an extent
> 
> From: Filipe Manana <fdmanana@suse.com>
> 
> Some refactoring and cleanups plus add checks to verify if we logged all
> the csums for an extent, triggering a warning if we did not and fallback
> to a transaction commit in that case.
> 
> [...]

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

-- 
Johannes Thumshirn <johannes.thumshirn@wdc.com>
