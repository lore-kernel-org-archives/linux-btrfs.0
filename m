Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797077312;
	b=oqG+zHWiGIMNGdg+TxRHs5VxXxO9AUdIFJFEK+j9YCfJnEx9HRT1ccrtNPZoSoC1K3rq
	 wV/jZtXQfOIrUk+DzTuIbjeuJm8ul/V5X3/YHqQpnGoYyfm2PXNtI7O+DTtVDt7n1lY66
	 Hrebjfqfy26bJFwguQt5OD2rv/LgACSTRjJK1ztFcLvkXyIBECcgaQpALztlB6Iu9gg2t
	 j6zgVHr/iATTnMCcjdWUxxKZqNcmzeJIwqVfqXm1IDG9f+vPrVPaky7gujigUQQldBAQL
	 2KhCw9eYyiG6E69oqHDtk34BH6WJlA0Jp86MtN57YODcbOnLeJFUVWWC45tOYim+olA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077312;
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
	bh=7RNtSNZFK+sF+3IQk31HclcImbJKFvdDVENg/mY/w0Y=;
	b=bzGFllyTs7jesjzUtnu5+xJj64YpMZM+iJwkD139izvookNQOsYoJi13R8DhYYaHD/yh
	 DLeTs2qF+22ZUnrNW5R8dZ/Hp8pbQ2dpdb0R4A/+fvN0dro9i3lJFJam7k20OIf4xXmF2
	 GcSQuVSP3OoILtTOriMfKhmqY+x7qJ86pxYmAL7SdnslwsKYAQMt2u8cUCwB9UDNUve+C
	 q62KK+/IyJ9J47cXHqmY9GLFz0V+WJtfATlM40052a1mjF9UxvCQY452kmqmI+e6C1slS
	 L6wukiLQ9J/nxfkhXRiCyrcIOKdNLkiYCirmpk+eN9GiFxwYZZLJodjuaDTXNsfBFLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=dceyRQJ+;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=GgLKkTUC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9CF606A31A;
	Sat, 12 Dec 2026 12:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=dceyRQJ+;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=GgLKkTUC
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797077312; x=1828613312;
  h=content-transfer-encoding:subject:from:to:cc:in-reply-to:
   references:date:message-id:mime-version;
  bh=SZnH5vbVSbb4PisHcMNl2DckoIrirWfQUE8xvzsjOIE=;
  b=dceyRQJ+js5GjwzzDrbl4ssPYyKDPahs3T3nGm7LPe5Wx2VfH3Nv10BG
   uh+4M1ngPOZXNoO1IsYdhfR5bZYsj0oeLHNXAfsNhGRv7u1ljqh0IfP9u
   +IwA5OlOP4wp7BUoR6+NJ52a3lgOw74Lq8Dv72UqGDfdFWEf+qyNqVOGS
   CCbXAU48JGkngfJdDf2i50riXuScgVFwdFTB5NClYXUAwpxPVL2tlsi3a
   pvU4+gWJBahM+fo2EKnfgK4zh3AdjISIUOQu8EWaWSJxOc28GKNU9ppwS
   LNbt9q9bCz2TdN2mymOL/4ctXtPrMbXtPL5AeoJRAEevHq9X2OMUikqgk
   g==;
X-CSE-ConnectionGUID: Doed2Pw/RTmwX+NhBDev+g==
X-CSE-MsgGUID: E4NWGXFkSbalb7binNlpxA==
X-IronPort-AV: E=Sophos;i="6.29,96,1794844800"; 
   d="scan'208";a="162163425"
Received: from mail-northcentralusazon11012011.outbound.protection.outlook.com (HELO CH5PR02CU005.outbound.protection.outlook.com) ([40.107.200.11])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 12 Dec 2026 20:08:26 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PoKwpnnSBTryD3ZgXjOUh8z6bQPtsjK5V1nWZFlOF78QJDRprWAunRB3h3r/xlBAdLOGEHuqSFD5iL2UrNwFamtuqrUbkdRBwOTGF55DRKd9BvkI9Sr1GoUiauk1ZhRfsN+1TR2PsU0V4kB7GJ/aW578nPBt6RWkd1M4VevV4xsAjm/mrzthLxW43/qz6Xlcx1aZJX6gDzFDH5QNnG7QuLf4ueS+6HKwfGA0zWCpYtNCnwLDyQZHOwhjOxZAEHiPfIBAYixmNr6NmfDSjuNS0B5TKtB+bzF5ClsCBBONNP0AfNizs+ZD5OCP5gjm38v8wJcTOXBtNqqQ3MW2bPhCpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7RNtSNZFK+sF+3IQk31HclcImbJKFvdDVENg/mY/w0Y=;
 b=qd/scLFk05tKHlm8a81+FR3f1OggPyHVr8q4/gg5+96PyQAJperR7T4+lQ8yKCTR3NinUkCHPuDLhEqnyPT67ejGW3OO8MIOsKl4qh7ltGqmpKP5AfySLCSsQPmNiZ9EokfsyoXUPSIEPSQbY52FQTsE+dASoT0w/qywi1RPJtRfpUSoA1b1ZIUIqlmdDzeug5GAji1JZ7ELx56wRWSR9bFH0DmZ0In7LlWToxkC7feBcwL4RoVI4YklqCT2GClUfCdRaKB0IkLEXdn2YKQ7OuMvuJS/El6gqrS5Z+seS9WfdBo9koP1ecdC5yYiwykeO+OeHPlg2myj4ecxN0kQmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7RNtSNZFK+sF+3IQk31HclcImbJKFvdDVENg/mY/w0Y=;
 b=GgLKkTUCeDHY6nbxNPEc+GpGeOqrxOMb1krgtNdXW45HmSK05CI5QiXUlQMF92QHt+lAg5/gYm/ps61WcI3f26cqT9phSxzOeXYzmJEY1NrO7oDdp/X8P59FgAMJE9CFUCTlEV7/zqHzCKqZybC6Ix7fzoPPf/5jLLTt3eZSXC8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by MW4PR04MB7234.namprd04.prod.outlook.com (2603:10b6:303:76::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sat, 12 Dec
 2026 12:08:23 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.005; Sat, 12 Dec 2026
 12:08:22 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 0/2] btrfs: zoned: fix partial truncation in
 btrfs_finish_ordered_zoned()
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>, 
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Naohiro Aota <naohiro.aota@wdc.com>, linux-btrfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261212084806.58876-1-zihengw03@163.com>
References: <20261212084806.58876-1-zihengw03@163.com>
Date: Sat, 12 Dec 2026 13:08:12 +0100
Message-Id: <179707729205.2092252.18169317823315003295.b4-review@b4>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=654;
 i=johannes.thumshirn@wdc.com; h=from:subject:message-id;
 bh=SZnH5vbVSbb4PisHcMNl2DckoIrirWfQUE8xvzsjOIE=;
 b=owGbwMvMwCV2ad4npfVdsu8YT6slMWTLWpom79Czm/NSJziTqe6YMG/I7DX/gu4UTSuZPjGDs
 7g9qj24o5SFQYyLQVZMkeV4qO1+CdMj7FMOvTaDmcPKBDKEgYtTACaiYcDIcJ7jTMLKsLMCcxMu
 e6wOuOR45+C9mbOnSq4s1T+679UPTz6G/z7sh5fu+Phri7l9x5rIJt/gtvvSSQeOhe45Lire9DT
 6DCsA
X-Developer-Key: i=johannes.thumshirn@wdc.com; a=openpgp;
 fpr=EC389CABC2C4F25D8600D0D00393969D2D760850
X-ClientProxiedBy: FR4P281CA0219.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::9) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|MW4PR04MB7234:EE_
X-MS-Office365-Filtering-Correlation-Id: d4ca40e2-a290-4e08-90fa-08df58489e58
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10070799003|19092799006|22082099003|18002099003|10067099003|261022075727099003|261026121527099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Ms3hTWYQuSLsgkVACuhj6iIV2ZAk2snTC/6165YjxITjmzJC0MRrS6cICn8k2b+ixTviR98gZ3bAoG5NLVG74cMJ4s/mjgsMZamutP3M3NxIjUbvmiCf9qVwuiFdYdZ7ti3e3gv0x/z+rIJEF3ZAElZuS30tkipjueZ6p7uZwuMzWymZdf32udLNkvaGkdyo6vhFFpLU1VIRE67/DArhgYIyxOQ+UaGJlfHlrAykUp6lqdmKZs2Q5LVzSVy+qcAnuEJF7fkJcm2MbDPD10XZUsmkpDycbAwaa9h8mU3A1oGrZWlbxfz7fM2Ipd72N5PQTQ88OIuoVlyS3AC8o6CpvdA/2vchcZipa9s6FKhSMW1h6EiOCvMbH5K/l/paQ0kjZaCSE5yTsi0ZaW6yaz6SR5Ka1NCERUnvwEB6s05Hg4YlmNa4wYg7jP0RJwLX+bGARruSifIU72p5Q1KuxO12VOx79g5tQKAIGR9JIs1VsZmi1TiJJscWcolxUEKiF7FCXnc5sGZBhwTKsuiaHWHh+eW7F3CQ/Si+1FM6auJjZ7lhjLOgq8gSpIGKXMSy1gaEqKym2+Toq9K9LFFCpwuA1d9IvhxC30nkVHYG7JTtEQqVEqWN7YRJVsOfePhXTGRjjHiCa6qP3mWU1ketUMQsy6K0YZtn1+PM4Lmg3ifzRFA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10070799003)(19092799006)(22082099003)(18002099003)(10067099003)(261022075727099003)(261026121527099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YXBoYzRVRU1pdHpZL3dhbWlTU2NOR1R2VEVqVmZadTFkZVBvVTVZR1UwVWc1?=
 =?utf-8?B?OURsakplY1VGQWdpdHJreW9YWk5pSXRYU2N3OUJrUXFaeXNSRVdoOVR4blJ6?=
 =?utf-8?B?bCtaaXVTM1ZBZC9qZFJkWUROMkNmbXpDWWJnSithd0JNRUpDd3lXVTN5QUU1?=
 =?utf-8?B?aGJLeng3Qk9tdHNEcys0NTlxRTN3WjRsL3c3RXBQT3Q3M2VkQ2tDWEpJUVUr?=
 =?utf-8?B?Ym9XTHpQaTVrM3Mrek42Vm9salJ5NjUwQ2l2T00rWGZueXhSSjk0eTRlbjEv?=
 =?utf-8?B?SURxWjZ1UWNYOFNubGVGcHdGejEzMHY4SXVpVjJXTzR5WkxIK2lqcUVOOSsv?=
 =?utf-8?B?azNHWmlwQlU1WkwxcHhuL0tJb1MzTXVRcTZvemZHbG5yRWhPdzFnUzJ2aTd1?=
 =?utf-8?B?MFREbHFIYUhQTmQ5VGZnOUF5aG1mNkF0VE05eW5sVjFrakNPL1NoQVZGeUk2?=
 =?utf-8?B?c1RhMFdkS0FqZXYyeFZEakRySWxxYXVOanB1Mk9hQkprZVlycDc5K2VnMEhQ?=
 =?utf-8?B?bDVVelQrTFJSS1hqcUJrSGpMaERzSDVIV21iMlhKbDBGVk42Y0J5OXpyS0lq?=
 =?utf-8?B?b3pkNTZxaERrQnFreXM5NXhqWW1xMlNRbmE5SGRHMVB0MXQ5SGpFZjJnZkhy?=
 =?utf-8?B?NEp5c1JOTVZ3djRJZ0dwancwenB3aWRxbVZHNzh5QmhZTC90ZGRueTFKZVJz?=
 =?utf-8?B?M2o3c2w2c1Q4YmVQYnVuajNLL3lBSm1TT3lnMVkrNm4vNWdwTEZCWHhzZ0Rz?=
 =?utf-8?B?cHVNdVVmb1RnMSt3bXRtZnVqQnNFbUVtY3pWejhxUHpGRzl4OGdDYVRidlJW?=
 =?utf-8?B?TjZxbFFiZk56Zi9IMzdxd2lZbU93bllMWjUyNE1nUVI0KzZGY0RtMlplRy95?=
 =?utf-8?B?STJkK1JLd2pMRlBsNHNNV3lrT3NxQ0FpdzJWaXZQTE1hK2hvd3YvNk1KbitL?=
 =?utf-8?B?RFNzcHpoV0NTU0tTQkw3eWNyeHhncUgvanJOSTNyQW51ZnhQNHlYdDRsYU9i?=
 =?utf-8?B?dk4wY1lxTEFGL1Z1VWEzWjFzcHQyd014V3JOVjZGdCsrc1FnekJETWRtZHRW?=
 =?utf-8?B?RmJ6WVhNZjUzdFYwVG52REJJOW9mM3g0VFkwV0tDUjVtSEF3alYxVi83WXl3?=
 =?utf-8?B?elBPNnVUOUc4TG9OamI0N0U3aG50Q0hIWVgxWnN6U1grRHNVTE5jVWFleFZP?=
 =?utf-8?B?UERGVWpHZW9BbC9nN3RsQnVkVGJQc3JiaUxXS1BtK0F0V0VqT0pzVnlqcGg4?=
 =?utf-8?B?M0NUSVJqRUNzTkJKanlvd2tudmJ6MnlOYW50dXVpWHJ5VUN1QVQ0YW1KOUtD?=
 =?utf-8?B?N0VhcTR5NW5UVm9CVXhnVXJkdnRac2wvZVQwekdvcjZjQVJOT0dxVzAvSU1D?=
 =?utf-8?B?enpTSUJQNVVHVGVGbzFRMVlPWFFEL1hoc2lsamlPYk9zSjJDeHphOUEwUTJy?=
 =?utf-8?B?TzBrNEVLZHlGNjdwcTJEdTJ1SjZ6N2hjb1ZldldhSmlHMUkxT0NqVGlqMnJu?=
 =?utf-8?B?dlJIOFhRT1UvNjU2ZWh3SG15R28rbkY1dnhRZ0VDWFl2M2ZUNnNHMWM0UmlX?=
 =?utf-8?B?V3pHZCtqNXVIZXdoeVpVOHczcWlMTHlnNHZLTm1XOUc2SU9EZFM5MWIvVVRV?=
 =?utf-8?B?aCtqN1JSR0h3TFd5K283ZG5IU1MzK013V2g1VFZicS9acnlyOFNUQU5ieVpT?=
 =?utf-8?B?R0pKaEFRc1RvU1E1TzNGV1E0Z3lKSkRndnZla2NHcHdzUXZoYm9TVS8rcE04?=
 =?utf-8?B?Tlpidk5JTlZEWFNpWVd5Qm1URVlxejR3Z29JU2RUbWdvdG9qM2N4VHVLcVVZ?=
 =?utf-8?B?VEMvZXZCMmRxdUpNZFIxRDdaZy9vaCtseWVWNE0rbVNIS0RDMGxEb1dLNFV0?=
 =?utf-8?B?VlRsanYwZFJNWDRFeFhROU1WMytGbUtJMmZxRk1XaThkaXFqT1BYMUtlbFJB?=
 =?utf-8?B?N0VHL1VaMnNuZk1Kd0ovd1dySnBtbTdUcDFXNGp0SnN5YktaNjBmMTVpY0N5?=
 =?utf-8?B?dXBIL2lxeGo2NWVsMjNnWkk4Q2RtMklvT2FOZVJ2OHhsS2F2RXBnZzJxaGtO?=
 =?utf-8?B?YnM5NGgwYkt5eUFNeEU1S0dKc2kxc1YzNVdiSjl4RGpuUDU0UEpDNVc1VkRs?=
 =?utf-8?B?MjBjcWNZZlkvdlk4Z1NpSGoyTmlrUk1VT2xNN2hURjVZcndrMWpjR2JQNnBC?=
 =?utf-8?B?VmVMMDBIajVWQU9jV213TVQvc2tBMmpsZDhIOHRHQ1MwRTNySzlkYXQzd01S?=
 =?utf-8?B?RUZjZFliZjBTV2NOYVNaenNCMFFXNkJ1Q25nNUlGVXhueGljdDhmTUFpWXho?=
 =?utf-8?B?WHB5YmZTdWNZZk5ZZEt5UkNrS1BBVko3cm5NaHBqR09Ldy9oV1BYdUtvdmtS?=
 =?utf-8?Q?rB0ny4zU3hnJC/NfjyyTezNfzyuIZKBtW/X1Zj+QgNipR?=
X-MS-Exchange-AntiSpam-MessageData-1: XrAEbpKXa4/kdXdlsdiDaoeY22B3M42OOfA=
X-Exchange-RoutingPolicyChecked:
	CGenUT7Bhn+SK7+2opkDLg/sUnliCyix1+C3Wj1NcZS9yhE6wQm4wUUf/B9XUir0X+mtIR5n8P3uAUv0AKhZy2IxhnWt9QQuy+++Wv8tOJLxHNcmCha5OABv0CsemSJtvDfNUH+pf8yNzGaNvYVOp/VApX+O7dUcahdp4xYub48UC64jgZsS1ROL4cWhSlzI2sU1ewahv8EPBRemaK13nI8xvupwE8D9JDaBbcd1piC4qQAyTRaLm4ELGMhvrNgRiT421+Hjlcdafg82EO5HbCf5/m4ikETn6YlESBCYSNxWIvMSkz8bwR2EyfOCvvx4slEl3NB9RPRfMpxcs17D3w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	n3o/TVEuMgmtE0OlS9uW5QoDoIBcmqNbflfY4zvNHeR8pCSbVrmgVwPt3ul9XKsyACnoeqMw7yqY2jHojFpqPVU+dyFWWS6wkr/XAe5C9huGQbR56P3Vow0D2MqySJ3yNYKaOs9hWNNBV+92e2Sn/dc40FCCCGdcW3T7aCfEv1i8LpzPDhpjmCacN5ZqgrTRJK1S73JvdRUqg+8qzYgh9AAT8Gmf/J7r55pOlnAauHM65+KRmBGO5JZmhZ45BVR7XYLJZ9D9HI7BJ5S+vjyhk8WY9OFwaSHUzeEPxHu0MdZGhNJEU7nlmeWP8uyfeh8SfYWld2s5wl3ATzOdLTvJGYV2qycrMGhxZz+lLQNLxxInfQwwDJjYPl6sfVKxJaK+iI5Az/cA/kebFc5cEhBb7z1IxxUSjGj/hMhzCnZKKRyqbw1I30sqCkZzb6hAk3sAOVUqX3PhgqGyCj/W3CToNxwNZDOnPLdCsQwke3uljtuSdRxQ709Yy/23yVCvn0Uh4CrVQ2PQyIQAC2V9OaEmfJOzFr+W5TyWb6SwDODz+/OWAch6ZSe0S/oV4vsBxAVJFKf9w78Fdknsf6RSelykQNL12aGhSLtFv3ewUdlsbH/CTiTsp7MykycxuZ+tFgt+
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4ca40e2-a290-4e08-90fa-08df58489e58
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 12:08:22.8775
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VMA+dKMZxecvsmXks4qMv+UxDy11ai2zf7a7y+S7RV29cu3SOqUh4e1Rsy074oSmihRjvPuxY3C/fTmkavPbOx46LS3JGji9MR1u+MdUlcI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR04MB7234

On Sat, 12 Dec 2026 16:48:04 +0800, Ziheng Wei <zihengw03@163.com> wrote:
> btrfs: zoned: fix partial truncation in btrfs_finish_ordered_zoned()
> 
> On Fri, Dec 04, 2026 at 02:20:49PM +0000, Johannes Thumshirn wrote:
> > This is quite a tricky part. As you already used an LLM to do this, can
> > you write a reproducer to test your fix?
> 
> Thank you for pushing for a reproducer -- running it in QEMU
> (KASAN + LOCKDEP + BTRFS_DEBUG + BTRFS_ASSERT) on a zoned null_blk
> device turned out to be essential:
> 
> [...]

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

-- 
Johannes Thumshirn <johannes.thumshirn@wdc.com>
