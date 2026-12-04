Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796394034;
	b=2dwK9BSmEeLoj6TzYnEIlrhOcgf7OAoQCAk5c2FYgZ5bd9DiLXo2SVkdnYxZO92Zjz7j
	 VoQ+3gmUQhJ9KboLgGCRcM2MemkFAfAAHOOmIxnjs0TNfMwJxH2PQm2ahRJQ2n+zemmYH
	 ewKxJnFhI/wZVJmnsPor2m8ctE2hMbkGhpkIs8bdWbEtyuw/cC7dqoYWRjONxaz695Aft
	 840+joWuKxkMS39/aYM9u4fMD0/GmqyxKVjIETGnmL1Bu2hm7NxTip2avs4HVTzQMokYR
	 EYHiEoWXd2xm83qN4Pyavyn1xK5ul8JL/Q9BtH7neT/fI9iwyVLgSE38scWw11wzuKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394034;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:References:Content-Language:From:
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
	bh=BWJWqiQnnfEXWnuv4PjDoiSB9P2ubY90152ihqsyHqY=;
	b=vysrz2ZhsVwtoc2RA459boHPah7l2AboNhkVFLF/h1QbQlxEnXl9O3lZk4PbNFt7+eWn
	 DHhQ8dx/oTPedIkutk+CcQ6Rkdx3YGiXeXdwxtrVUPQCzn84pWsR52wosHnqqiTfrkvPD
	 FxOeocgSNAuztkRnFST2uMm7qRrbNIiN0UAI/mBLWfPxFgg23LInBMZ7RqRnWxJW46QjV
	 5++SsFG/vZQUcbICFNcWZ/VKqDwtiFeqJuLbeMSgu78w9GMkvJixxH1yqgNbRjf24awH3
	 qnnHpwjdBP+3BZU1ynks7UVr+inTSXX9eSdtembfYX1CE/UnIP7T6UnKe9pdhA1qVpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=bp+kqOP5;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=K1EnUwgo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85B8606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 14:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D85B8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=bp+kqOP5;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=K1EnUwgo
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796394033; x=1827930033;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=BSb5ZC5gsHIIyp/ulu+2cUrSAoibmkFHlyD4b1yQu/4=;
  b=bp+kqOP5/yPPexIp7xTFHH+/VrHGyLRLT8Yo7CACIekCFsVzWsMIA3nf
   L/kymLEezAIOTuFYq+ce4OFpSESyeoXLyPm9H2ovSQyt9RXni0Ab77g1a
   YGNukCrF3vaalalBsrYoFSU+aVaF9a3JZhvPG6xZRkBwRWo1SbTDXOUcw
   eqOrOXYd79DQK9fhAUsnxTNJ/5R+/HXvChL0BJYlN6wP7ihk+bn234PyI
   pFhd/cah+xQh/64gagvQfSslHprDjH+QZDks0TFWABlE7XajsrmWOOyyC
   VHs5b/OZtKAWfOyAe0LgtyoG6efQF0uW8a4W45kcdeYJPHTOi9wlcVM8v
   w==;
X-CSE-ConnectionGUID: SCLlgT5/RUOpC7gnbaZr0Q==
X-CSE-MsgGUID: +GWIPV+WTXOyDK6ROd+xXA==
X-IronPort-AV: E=Sophos;i="6.29,78,1794844800"; 
   d="scan'208";a="160869971"
Received: from mail-southcentralusazon11013001.outbound.protection.outlook.com (HELO SA9PR02CU001.outbound.protection.outlook.com) ([40.93.196.1])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 22:20:27 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ftc1KgySkiWPU6a9Bt9lkk2B5P3H8o86YRO9E3QdZJo5X/+Wq/dWi4Et198BqSQ0NCPmbGss6gQy44dYZN36yo+MSWNUxAXyXD2t7P2aMJArK9OC5/PwK3OIWo9u0fy6XvpP4Op6bTbANjlGTitjUjOPuLGIDcJVrgv+cDY/RQFeFZcVzWDWakX82jqeT7jbVLDrsaolJPfVHwJnnxpRpTiPFH0GDOJLFBp0Ktp5rFEFU61ClkaTyOu2UCpkoCyw+DeXIbz2pwS92XLDRilENPDIv9Df6Kpp26b1Zzx12oqGEThYyGTxNUCUkCVriN4pM9HDqqJNBhnpK1u0NkhG7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BWJWqiQnnfEXWnuv4PjDoiSB9P2ubY90152ihqsyHqY=;
 b=gPsq6Mn5rW7TjCIsKog1C2dQXsRaCYOnUteGBOXupplczBRRQvSbk/JJ+Pn89AQhrA7/RfythCFmjeCCkAMurdt4kGqCVSURJ0CmPnCgPKHpF/u0J9MB0OHHcsZA8JkoGy3aCu0qV1N41Ad5HFqg/4gI/dpSfRcGQgPsjx58Z4zj2g17wUbodMnBELLd8vJsjRq6mRLlc4Nzc5SFpfdpKg4JG6DCX6Cbq8ZG+QWBmIOhdy3qKM28y1/CvViGy0MFbHyHLfdHVuXELOvai4D59LvC3E4wVx+Nx8P4aFgowh89fBp3ZnfYcmA1cxbJnkRg3RsFNuFc5YtDwehCFAIyfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BWJWqiQnnfEXWnuv4PjDoiSB9P2ubY90152ihqsyHqY=;
 b=K1EnUwgoKuwG8nRBG/JnLpDYXwunR3bISi/m4a7MqiIsDGTrl3RcQr3jwr8x+nUd7cFMIz1opPI/QSznSekvidgzhxCYJql7UJy98mlOyj+Gy+6qQORH1n6iQ9PFDucZzQwB4jn9fTUWlDeF7vi9NbsQ98NXezimOGkR6jpfjVg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by LV8PR04MB9103.namprd04.prod.outlook.com (2603:10b6:408:25b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 14:20:24 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 14:20:24 +0000
Message-ID: <e7b96c5c-aeef-4168-9dfa-a912326706cf@wdc.com>
Date: Fri, 4 Dec 2026 15:20:20 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] btrfs: zoned: guard end of csum_list in
 btrfs_finish_ordered_zoned()
To: linux-btrfs@vger.kernel.org
References: <20261204031023.1758536-1-zihengw03@163.com>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261204031023.1758536-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0147.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:95::10) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|LV8PR04MB9103:EE_
X-MS-Office365-Filtering-Correlation-Id: 84cac2a7-f0a8-4901-67b9-08df5211bcbc
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|376014|10070799003|23010399003|366016|11063799006|22082099003|18002099003|56012099006|10067099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261009223027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	zHlR2ofjLt24tABI9EKBNJJJk0RxaGsdCuTJ+edbafR6f6+1tFUFg0lmcRKswc1owuduOL8rbkf/rKDIYeWXeo4OXo14DbKFVt2Mjvd/fXWcwLBgvxB5dNWjmF9lSn2Ksqjf29HRvVoUOUxj0uA2TpGWOZZYKZRSFJqZg4xaYpuuXhcXuMj7EHLd5WRQ5+ISwGYaOXUFli7bUtvtvNLtDOC3uciaH5Dm29TXmuBxZN0WidNIrP4tmMjDcDKqaKLkpAmahPqHfqlVm6JEWvchhqKTVXHFIFpN1cvWZbWMrUw4kXkbSLnEpx0XcOmhs9p9gNt2E6a5GeDgsWbfu3Th5MzoQ+uFiZ/ZLPaR6/G2Ts8Fz2L+KEqfpKucacOQ/AWDYO4pPT5bI3LE8fE1pF04p20AIkKx4uXMtsYLQGm6s8r6QID1RKa3pvEFGlna0XfRpbQrdYqShr7r5lE1nbtNf1VAt1BAV3pzuOZs1Q6dUI1a/+x333rDMVBVnx496T28V3+nI3CaZQZ+5senhHdZqXEE+StpOYwQGdk/LSdOw6XQmbFD2URbjnFRgfJuqxOiEjTMiiuM+FxsOuBzWfoVfNXcjKKg9a51Xdn/09zci7VHGTPfFJs5FATb/7OvYbks36ZZekRCuhh2XFIzGKxvCO0x3U/H+J17vy7bY1GMJRE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(10070799003)(23010399003)(366016)(11063799006)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261009223027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T3IwOEhteWRFSW1sb1hBblgrVWR4NkV2T3AyNzB5YVExUVgyOXQzUitoNFNo?=
 =?utf-8?B?c3VncmV2VnREOW84QU5HK2hkdkkyT2xucmFMWDFJK1ZXSEFpSU5aZk10eHQv?=
 =?utf-8?B?SWNrcDVaS003VkovM3NPMm52eDRFYUtBaHBBd3VkWVFZM1V4NU9kVk0zbXB2?=
 =?utf-8?B?R0EvNkVjcFQwM1Y4VzhhR1QvVFVsTUVaSDVtVHlDUGxwVC9UdjRSZktEdGFO?=
 =?utf-8?B?eS80WXhRb3hvOE5oMmdIR1VrTUVHREhPdXJ5NDhkeWZ3QkgxSWF2SjNtUkxJ?=
 =?utf-8?B?ODQwdHdRR2NyTXI0d2Y1cThMbDExc3dLcUQwUTUxeGcxa0NZYkxONmxPS0xU?=
 =?utf-8?B?aGd1c2wzZ3NjcGZteW1jNS9LTzJsYlFYZ0NRNmRma21ZZ0lWcE5GOHp0Q1BF?=
 =?utf-8?B?WlB4K0E2ZVRCekIrbnRhbzhOeDJzQ1o1YXY4aDhTcVRaaVQxL3hIUzVxbmhy?=
 =?utf-8?B?Z01uUGFBZVAxR0ZpOXdlWVdJRUp4ZHdudW1MMlVzbmp5SW1GTDZSTXArejR4?=
 =?utf-8?B?c3lvbzVoSDVQUExhTldZVFFPL0phTkRVMWs3TWE0QzN0RU90ZzQzSVNYL3Jh?=
 =?utf-8?B?UGRRYmk2QVZCUjdpeEhvWmRHQnZxSHJiYkJ3emplUGpQM2pCR3ZQN0tXM296?=
 =?utf-8?B?N0N0dk1HNUg3QjdPM0dLU01qZHVHU0NFRjRnRXNHZkVnU0VNODYrUWxYVUJ2?=
 =?utf-8?B?WnJVc1RJcDY1MTU3TTNDT0UrT2VybXA0OW1qRVArTm1FTlVnUUJiam12Q0Rh?=
 =?utf-8?B?M2RsWW8vWktUTjJvTUM4Y0lZSjlUNmNTZ1pHdWhrQTE3V1lYUWVzaGxVR2Ni?=
 =?utf-8?B?Mk1WRFQxWDc0cWtsRXZWSUs3ZGJXQ3ZiWWVMN3d1a2pLRDRGTEV0NlJCR3No?=
 =?utf-8?B?dStHZnk0QlRMN282N3NXbzNhcnY4dm5zWU9SZkFwbGU5UTdDQ1I3OFU2U1Rz?=
 =?utf-8?B?T0Y4d09mcXJtWDM5cHFPbHh1VVpKL29Mc2RCYTB2cDdzd1g0TkZHQlF2bXli?=
 =?utf-8?B?djJnVW1Cci9XTE12WTcwSlEzUlkyeEV6ekdCK294SXJSK0RTa1Z5N1NBd3Zt?=
 =?utf-8?B?TGVZQW42Y0lEaDRERHdJcUVVTEhzUEVvMkt3YkcrUmdSblN0RWNRQ2VaZllD?=
 =?utf-8?B?VWVIWnlFZ3dTRlZ6R1NSUVppRG1oRUlXdmowbW1HZEVxdTZHZlFSVnVBN1ly?=
 =?utf-8?B?c2VKTC8yZ2IwMHhhTGVkaDVEU0E0YmhHelUvUUhZZFNBSUdaeUdtdlJJcXZL?=
 =?utf-8?B?ZXRIOWkvNTlBd1RmbXlyeVZjVFZ5VHBZSndxUmRsUDkvbUNiNVBNalJPMFFl?=
 =?utf-8?B?ZGZKVDhvRmxxcTBQSmJjMjhLZUpHUFVxeW5oVjZVckRSRHluSnlRaStZT1VM?=
 =?utf-8?B?Vmx0MFlMb3JlV3QrVkJwMXNVZlQvUzFMSStnaE5tT0dvQ3lXR2VMT200Uklx?=
 =?utf-8?B?NjhpaStBcXhmTDBYK3pBV3hjZWloQ1Q3Rm5ZU2lhUk9CVldHa1N1ODZkNG1O?=
 =?utf-8?B?SEVRWENKMmpwRkJEREtWWGVSZkI5eHd1S1JTMk9zQ0praE11emU5NGo0dERV?=
 =?utf-8?B?OWRjeTEzcXNHUGVwRGY3YUVxSWR5TXNsYzBXdDRnRW1wdEhxb3AzVlREZC9h?=
 =?utf-8?B?bHF2bU5ya1doQjc3bWdSSnZsa09jR3lObU94R1k2ZEdoVGdIdzhYcmhFTE1Y?=
 =?utf-8?B?Y3NTWGhXaDdmb1JyZ3VEZ2ptYmdtbnp3R3p5U2tUZzhCTWEzbDdVNTZRbVZr?=
 =?utf-8?B?SmZqeHR0cjBpYm1CWmlISkIwV1lHODRQNHlEQ2VLN1V3V2Z2Q3ZRcGYyWHh1?=
 =?utf-8?B?K1IyMmdVVDJmdXk0alFjVVpvcnJaWG5zRWVXbUFJOUZ2ZUxXUFd6K0JlT1Y1?=
 =?utf-8?B?ZnlweTJpK1FqaEhvUWNaSEFFeHdSMkplbU9KV0svTlVZNUhPVDRjTUV1RXVu?=
 =?utf-8?B?MUk2VDhtYzVIVFZCWEVjR3p6MkZTYjVGa2dlYU9INnpzVzBFMkprTlJ2MFJv?=
 =?utf-8?B?MTlFeXFjMEd1dTJaVDlkNzFUaVlKVm9iNE1qbWcyQWtUbDd3aEVjTStMQ0pP?=
 =?utf-8?B?MWlmbWRNdGNSbUdESFpyV3dJN2k5Z2JEN1R4VGlJNDlhTjNFWFI2aGgvRkJK?=
 =?utf-8?B?ejJLT0N6QS9QK0JTNU96MHV2VmhnZWR6WDlqKzhDbHJjTyt0T3JVNXVybS84?=
 =?utf-8?B?MFJ5OUhOYmZMcjVCMSsrOE1yYlpMUGZnbUIxVnpJWHZaalRFbGhKVVowUkVL?=
 =?utf-8?B?T3FLbUx1Z1hLR2pGK2toT25zR2o3TzArMUJmWGExRTBqZ245bVdvVVhlL2xl?=
 =?utf-8?B?azdEUHlEdUNIKzkxaERyWUxRU2kwc0hBKzY3QTRRc2ZPSGFCTG1EVDdvVjAx?=
 =?utf-8?Q?y1U+Nz4Nm/18oe1pln4xSEPWH6bBt76n8RmI394wp9aEa?=
X-MS-Exchange-AntiSpam-MessageData-1: M+0Xcj44lr3LhaUy4AcubxHDqpKC+m8t5vA=
X-Exchange-RoutingPolicyChecked:
	eEFZzOatni79IE1F7oFIQjygYvvWoQCsn6lpHJifvgZk83PEC0Z4N6naxmsKilA6uc5eI4u4bY8mQyXG4mhjDeU4NfYLqxqugVkY1Ztw4zSXmz/rjJSWvq2KQhWM1lCjkYR6fWnJzrxtv3cgx3NLIJBxK/tXzGDNadG9ES+xbmue7NWBXc3x+Vg3jlg7il7uKRE0APNtdWkDOyMrQuoXBgZ1Lpz6yg8cb5GGVZZKk4UoZAcKfQqUOacpybCt1MiNAMudiJzoj50qKvA7xUX96AB839w7tCyZpcjLx3Ve2M+O4HR/S39hVzIW31E4epuLdV+ha020dZNdECaYOigotA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	nlNTSYyZSFQnvpJnIKjT9iUQL/+Ml6akpaogiVYZiQKj6891vGUju5Zn5iPm6t4YCstrNFQlQpBbwUaBsIHqUb3vI4eRQgtFW71yVmOAwW7nx/34+yr9E3af83bUSVEQ+tgJs2W4vrtdMYFMnQROsqx5a9irrwhM4Jn2fnbAqQpVVtChgHAlLWfMakbIylyXHiLUaEvo8nVgjbO7VGvh4VjgvgBBd+tiVE7EGJAxF7DFZLWE0cDVzvwgfa54mO2Qj8Ior8c6sRXkI8bYtxC0tPSFMaiZJUfATGEJIJXjd2QkbsjfhFIQnCMWFSFVKu7sxyhT61tDx2VoRx1bMraiqgq7nG6n0o3G6Gcl4bQtrrO+QdzZ6HDKV9Ih2zUZfz6Z7ADeJPvpduEttNNhld2+uQTaXivxEhfqn9dCdMSnAd7rnbLFBEMWLxDUXF4pxJy+jQpdtBPdHrqMWKxReF3qeeXsJ70EnkzFLyrJlp/tU4K1mJcg6l0rJiiiFy0qAlV2VJrjjRns93fWczSrnEEdt1oZVbGdhOjkmF1Uis5h4q75FErddHmGxyB78r6elVU5Mh9rncEy66yuBI43PE2i4fsA8bIKa8VPfXXTqS546+UCnwQ0ukysgUfkIcYkq68H
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84cac2a7-f0a8-4901-67b9-08df5211bcbc
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:20:24.6329
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u9GrYtgLxnh1HkjMNO4o4YZVc5/dF2Dlil2eWzgrgJCbMJy04XthsKHeV3cK/QRyXhqWkYsjGCS/HhO93ovO5NZM+YX88qoxwqXwOL29MSM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR04MB9103

On 04.12.26 04:10, Ziheng Wei wrote:
> In btrfs_finish_ordered_zoned(), the early return for
> BTRFS_ORDERED_TRUNCATED only handles fully truncated ordered extents
> (ordered->truncated_len == 0). When an ordered extent is partially
> truncated (0 < ordered->truncated_len < ordered->disk_num_bytes),
> sectors at or beyond i_size are marked finished without submitting bios
> or adding btrfs_ordered_sum entries to ordered->csum_list.
> 
> The loop then compares the accumulated csum length against
> ordered->disk_num_bytes and advances sum with list_next_entry(sum, list)
> without checking whether sum is already the last element of
> ordered->csum_list, causing an out-of-bounds type confusion on the list
> head.
> 
> Stop iterating once sum reaches the last entry on ordered->csum_list.
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.

This is quite a tricky part. As you already used an LLM to do this, can 
you write a reproducer to test your fix?

> Fixes: 71df088c1cc0 ("btrfs: defer splitting of ordered extents until I/O completion")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>   fs/btrfs/zoned.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
> index bdadc704c..8e966afc1 100644
> --- a/fs/btrfs/zoned.c
> +++ b/fs/btrfs/zoned.c
> @@ -2158,7 +2158,8 @@ void btrfs_finish_ordered_zoned(struct btrfs_ordered_extent *ordered)
>   	logical = sum->logical;
>   	len = sum->len;
>   
> -	while (len < ordered->disk_num_bytes) {
> +	while (len < ordered->disk_num_bytes &&
> +	       !list_is_last(&sum->list, &ordered->csum_list)) {
>   		sum = list_next_entry(sum, list);
>   		if (sum->logical == logical + len) {
>   			len += sum->len;
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

