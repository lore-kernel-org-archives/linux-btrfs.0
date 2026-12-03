Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796289676;
	b=tyFhaZGqxE/qc0GN1wahkk+fk9W2sMAgUCFe4w1CCS/ek0RE/FO5GgvDv6ImhCX+0Fv0
	 mRp+acOCUBFGFQcORFj/kjkViLnMFg2jP/0C4JwWKbz3NJHMhYawwnqltD4h4FydoOMoq
	 CbCwrwbGEBf+snhHY937no4Uckl7po65aQN4HX1/nXP1m+yZELkwNlIPgQRtujMxiohAs
	 7/FSq358xnmE47lShMaDnf+ro+jkjL3KsL/twqxFR9AAH4zto1u06Ar2kRT+EsaQGOdhf
	 REwjhrkTb5qsE4/Kbooj+SHKigLKpHv3giPbkM/B8j5II+ho8i38odsHs2CvKfw5szg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289676;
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
	bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
	b=xpxX0EH/FFHGrFyJ1Gh8lRi6uMnNVfRs74GljXA0vvfiVOxTpz5jZJvGAtqFCTXAfRT5
	 7F8ivq34sdfi4A/tDaxsigdvxYGM4Blakf5BBwujvh/WyR8I1nFw9NS73OmbKd02QvV0l
	 yEuVAw4ePZ7dgZuSz61FAAi6yRvbauoU3jCZKIbh9dDLphOmo1l2vPeY+d2UGzjCGmvcy
	 VFMmQoKTY9oZKKe8ofsZ/GjVekRXRUhJLOK7yBUBzEytKWmlrQEiZlagkmV88WuhDUGBj
	 16anFBFao+6hGSb2mIvHgjoSWHvFw1kEse9DDdrjzuCcnqw56DtSBxnIFXMI09l700A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=I5mVVSB7;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=yeWgP00o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FD5606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 09:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42FD5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=I5mVVSB7;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=yeWgP00o
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796289676; x=1827825676;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
  b=I5mVVSB7ShhRHphG8YvuPzfF//Q9lgWru+Cqd8L/E78klGfaZe20RleL
   ugp9l3lilARAgw4KwkGtcI+n0JnzyHZr5reUeX3AJbEIDbA8AuWkp45A/
   ULSn+rWg3Pu1NpCxytkHCxiNelpZczDWpyZDaXkQtkfIsoMUfT1MWTg+y
   h8rJCZzdbmpMOpbOYeSlqCVGmAypXrkeKLICZIwD6p44o8OGfO372k8OZ
   d99ir32x9bni20Erf6/CtjgH07mOtnKDK4yMg1ZdwY8IJWfieKtg63yF7
   gbNXFwS/a+pZNlFazIUPqLuhiwZxndEM5T5F4aQttEVRNRYnU0Yo3D5Tz
   w==;
X-CSE-ConnectionGUID: uhtDFK59QYWSLLQ79dSMNg==
X-CSE-MsgGUID: VWvm/acATIiYsNV4sdoAgQ==
X-IronPort-AV: E=Sophos;i="6.27,248,1786982400"; 
   d="scan'208";a="161405638"
Received: from mail-eastus2azon11011062.outbound.protection.outlook.com (HELO BN8PR05CU002.outbound.protection.outlook.com) ([52.101.57.62])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 03 Dec 2026 17:21:08 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ovTta5tH+HKlEstGK4b4E7N+cvoA1+L5wP74vfICWp6xe/VQT6GoAiijH5QmqC7TliNEqLsPxzAxRwAjkrSpS8p4a71ob2Txk3zs9bQ8Kugn30MQrvMKZnpcJUR2B2bANtBVbn9x/aCXXp8FyiAW3ujdox5NuVvz2LPwcwgFQZC4hMV+YIUeevdKc7bgYWsB7bK+w3oIcxzSDOBJsOFjDgz7fGsTp9zQtauGNHdTetjqhTQXPxNyKZ8yPV9PkqCLjKtey7F1lk+kJkzQHXdvEIzPRZxEf6jhW+PCdi/1GthQLAqPMNWJbtrGC+VlEToOmphfpU829Ynf3jwBQXLISw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
 b=rQTbtumc2KKul2XLikSL/i0R76JvO7pJ3mO/TSids0ezgX3P66HSAg8eoLXVkUnHTb2lXKzUbARthOSXHwG/Ow0COYgPnZLjolpKHePnqn5d1m04Q1ZOAkB/5S2R9Ml/6o191bKmMaMLL5StHJbVGPp+n0Xzhnu11GXtvEf9gBC3o5U+YlXUZKJaG2YNhkKQaOwkTqGn0carcU4jOg8NPm8LbwR8NZTOmhAC7br+OwbMUQtkQGIDzd5C5ATSVFEOhDRlJ7n/J9F2mykfE4l4oO9RfZgXMoM2ZWgQJjXAObbVbR5Dpn26AO7Gf1gsHJScTD+W8o3ijat+opsTdQ5oRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h1UF7RGtB1Pbog0NUMV8tDJBLwjc+mTRVhKiphrplxs=;
 b=yeWgP00oAgvuhGQpjiv9J6pjwfjbESjZEBIeduAhuOjolEFbxHrfhQI75EfwHkL17U6xXe6LRAuPXO39TLEee0lRWZmtMVchOdrvHeXDD3mfUy//JFLamgwJA+q9XmO2g+c1moNn/OmtjSdDuXas7gquAbPxdHTGOGbhHTiA8qc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DM6PR04MB6953.namprd04.prod.outlook.com (2603:10b6:5:24a::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:21:06 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 09:21:06 +0000
Message-ID: <f6ef8c03-b2d6-41cf-9379-f00aef5c87cc@wdc.com>
Date: Thu, 3 Dec 2026 10:21:02 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] btrfs: verity: don't end transaction handle while having
 a path with locks
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <78a91fbf251780a13130fbebbf09784c26d0b3ff.1795717429.git.fdmanana@suse.com>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <78a91fbf251780a13130fbebbf09784c26d0b3ff.1795717429.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0045.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:48::14) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DM6PR04MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 74285675-ea63-4020-e7d4-08df511ec26f
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|19092799006|366016|376014|1800799024|18002099003|22082099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	MGkRU/2RzhGmOCqwOjhtr/iz2o2KmYsZ+rJglKXdedWZOruSWldrP7iOFIubLlays0VMp/3OVxtt8xJ6cLu7l1wkordGVvx7TFu9g+XDhYKTU0MnLaeU6+5qj+Y+m6Swu3pI4G6FE5kkQEzSTrFHHXnNdIMA64hfHGX2/fVq83ZfyoNDPpZB0QbZniaPCs5y88DTSfWtV+g8deKvlvvLdDPh4QzoTATcnDS4x5RwZHaTdviHqxE5WT0mCTpaeb4tenG+cKmAZbyC5VA2hszOOWDh4DS56xwjAVkZYzdHc13QGmm/QBLLV8z+KXrToYD1OYfbSMYBOlQWIinjvQjQAxkYcgztIV5aB5XRsvZPxFxOHCyu6DdH9aTVdaw4TeRirE3vRLczPylClSHnl/6fQwxumnpXsSuLjlCllOSoyOv5bpCjd0jykbj12+J8Axn/yZNJrQY5t15M+NkYd+POdR1c/CBCk0M6OnZitwpou+7W17ICnP4kKve6ln6qJnibwYGMI6vNE+2KVKUY0PigscW9H5FhYqRX/KuROMK94nhrjHy3X4oHlsr4jwnkUENMAwoJ+NL+7AbgwDCdmMZwPQz4OBH2l1Y3WItg8arpdExsNBENLMQE9pM5mp3MaSgYOSY42xo/tVWlHdLCZs0bDgQdUjmz7kIytbD6YxCHL8U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(19092799006)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VGRDTVp5aENCVkd5UXJyUXpLNHhzMVlrU1JOTm5kYmFYS1BqU2d6b3AwS0FJ?=
 =?utf-8?B?YlpVSU5rWVNDb21RbkJtSE9OUDlrM0JwalBLbktvandzQ0xzb1lETmFGalAy?=
 =?utf-8?B?WjBmMFNVQy80aEpqOXVQVVVSd0ZCK3dSckdrVE9CN1NoRWRVeFNFY1V0QmFY?=
 =?utf-8?B?a1hxdjFJU1U0K2JPMU1wZjllRzJSRlhMTCtQZVpXekkrSTg0dEJrYUwyVjQ1?=
 =?utf-8?B?dWhjM3pQcXBSb1o4dHczWkh6OWlYRXdJd0cybmhqS2NMQkc3NFdFOWpPZXov?=
 =?utf-8?B?cXBRbmszRnB0UFJCa1NnM3hWZVZUSU52Vm93UlFkQ0cwK3J5dkt2MXdRNHlS?=
 =?utf-8?B?eUdQYlVJVDdacERqYnJDYkZ5Szl0SlJBblVySWFpK2VrS3JNMklkUnYvUkRs?=
 =?utf-8?B?Z2hMcHBnZ3VsNEtkRU5tS0RkM0dhbGgyVEZQOEJLNDNpRks1dlQ5UGhIMGgw?=
 =?utf-8?B?U2I2c0xMOWp3NFMyQVRPRG1UMkhTNk8rRGVVb3ZoQ0h6VUtsUFRObGM4c1Na?=
 =?utf-8?B?NEx0bi9KbUF1eVdJbHgzb3g4emVxT09yODZSSnlKeVJWbzBMbWpuM1hNWTJn?=
 =?utf-8?B?SS9lc3VvcVhYREdwbkUxTGFSNCtiVEJQcnFEb2U4MFlVSG9UZ0hVMThhVDdh?=
 =?utf-8?B?dUZMajRiN29OZkdJMmdxVW9RU01Yb01qRTEwd1AxVFF0elRmWktvZ28zZTNB?=
 =?utf-8?B?ZG1uZGFDTUcxanVNUVRISllDVW9wdmV3ODBWSmZOMHBEQVpjeTRyUnhXanl4?=
 =?utf-8?B?SWRoQU92NmVNZEwyU2Z2cm5BMzRjUTRTMkZsd2kyQW0vaHVDcHBaYjhwZHIr?=
 =?utf-8?B?dURRejhPNEJFTitualluOWJRWVFGQW5USExzTitDaG5hSFBNc3N0bVl5VU95?=
 =?utf-8?B?VFRYLzNLeWVVODdlSjhKRndXaG1NcXF0aExGOGQwUkpWdW9oQStKOXIwdjd4?=
 =?utf-8?B?bjNidU5rNUp5MCs5bXV3TEhUK2hPNkoyS1pwSEJXbGpzek5vWEhHK1NTZzJx?=
 =?utf-8?B?TzJPSDZnekYzRStCb0NoSSsxc3NkTE9SZ2J4eVZYTzZlR2d1QjhzTXp1anIv?=
 =?utf-8?B?NUdISGh4R3FsTGZaOHNqL0ZLbDNkNXhQSHIzN1MrUVp0cDZqbzZyQTdJNStL?=
 =?utf-8?B?Q1NDNm5yQkpjaWNJOGlOYUpOWmZOQW1NREphRnFwSy9RV0RtcFlpQ3FXOUto?=
 =?utf-8?B?RnhxcFBLSFR0akxtNjV6V2ozQ3hiT01UNmtlUEIvdU5Ma2NrWGt0K092SEkz?=
 =?utf-8?B?QmxlNUlrbkVXTDhMbjlFZ2p1M0JUdTBTRklDelI5d3NoVXltY29JOFBDZ3lv?=
 =?utf-8?B?cUJqVWI1STZ1RUVYc2ZEL1M3N0NPbWFiOE85TTZTQWsyWlJhazNWbHZ1enVY?=
 =?utf-8?B?U1ovaFQvRUlJbXFBQk8wZ0ZJSVlZYXJiVDNYSkdpbHgzOE54TWlRb0JZOTZN?=
 =?utf-8?B?cjg1TFpLWmdNK2FsYllnazdmUm1OMVloS3ZUYlg4NVIyN1k4WDN6RFFmSDRG?=
 =?utf-8?B?QlU1MzgyWGpCYjNtSnhkWHNvdFg0VllndjI0T3ZVQk03cll2L3l1MEhxeGdp?=
 =?utf-8?B?TWJDQ08zZXhzSzFRU3NIblhTa2hHTElENnNoaWNHMGRQNEdCM25WYXJkY0RY?=
 =?utf-8?B?V2dERzhwMnZ4Vm10NCs0M0VBeUN4NFhzemhDcU02QXY1bVNRNlNmdGVRYWls?=
 =?utf-8?B?Z2c3bmR3T1pQVkthOWFOVFJFbmNTQjU5V0JKM3V3VjJXRXRSUzZUcmtQeXFn?=
 =?utf-8?B?cWZoU0pQT3JVQ0oraDFXbXBVMFRsa0VyMTdnQy9DRUJPYVhCRWpIQ2N1bE1N?=
 =?utf-8?B?NWtXZlhRWjB2OG9UK0VBUmZLb0QwVjE4MVdra3cwOFBDMlNIcCtydmJjNkhR?=
 =?utf-8?B?Y1RPZ3dNRkJZaFBONWVPQWgxQ1pZQkVXMVBCWUpWZlJtUURsdk9kOTF0R2Z5?=
 =?utf-8?B?QWowd1FONmN2d3hENitiWkVHYnI4R0dQVzZLUEc3WGlDVWhnaVpycGpEVE9Q?=
 =?utf-8?B?c0lIRUJkVEhKUVlUUERlK01BUCtxd1lrbjVhTDhUQ1FwLzEzVDlnZXkrdU5x?=
 =?utf-8?B?VjcwN1RmWXV1aEFYOGFDbmdndkpUY3FJOFRNZHo3SXFqYmxTRGVSc0g2MnNs?=
 =?utf-8?B?RXNOR252V3A0VGRKYnVaRG9NenBpSEw2WVRhcU1HSVpyeW1sV1hxbUJkZXdp?=
 =?utf-8?B?OVBGbjRwd1JyU1ZMcGZJYWE4RFRXSFNaTU1xQ1lscW9GQklvd1pPenFOQ2Zi?=
 =?utf-8?B?WDNxRGpOKzZDckxRaWhtS3kwMjh6RVlaN3h5cTVITXdpVG1xOWRtbXFKTkh1?=
 =?utf-8?B?WkhvVnh6QkhkK3FxR1RrOVY3cEM4bnlqbGxGSGk3QVdoZ0VzRURteXVyL1dm?=
 =?utf-8?Q?1jDzEoY5uicIeaah0CJrXPasWFrfFWZxvas34DwdUgH28?=
X-MS-Exchange-AntiSpam-MessageData-1: FDKJY0biRpxoWsDjcgYhtvDr9BcKA02PC0o=
X-Exchange-RoutingPolicyChecked:
	eT9BNDLI5eMT7MayQBGk9EmnCzonDNPUuUkNexqR3RiEGk51yhmiYhqdTTDwS/oDFwVc3oR7N3OIA8o5Xe06lGwRxMiG3orlCY0GPID+Wyf7nsW4thSVbOLfdTCE4YP58rPoHTRkje0GxekwHHhawkjGEzvQVQmZy74sY5/kjyZ2HAmb6BoMuv3z6niV5ed1o26q4KdxD1ooeI6uuAvGJ8x1LfYEv5YbLGE00dCE1GtmLIWN56wW1ZV0VYnGkuKqzmbyenaqt9n/HFpQFoSPNsd2+sJvvP5dw7fO8KWwEErAGmQimNthIUIQI3tUFCQm41fcdMuXPqqBEAYyJPRGjA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	CCGK42JWW7w9tiXA+mF7Nw5JhzfwdK4yPBCs5H3yqfHSZUNTfznLrjVrJdjyhF4lrlxyNn97f58l/7/I9esLZEz9ui83IQfDNTwdPVTHxdFU+zsV56jwyvTQLX1oqvSXG/XZf4bU0GjuTG2PVdMDVefV8PPCsJtiH1IdsKUr7k4IhTONYLdZUhZ8lrYF8vsl1/IkswfmbKoDMliimHs1xEx5OQAxepsNdCdlnqX9z7mViyAF7JDhVOyAwo4HdVmoO8eZ3AaWSPfCbX0X+bEM5ifHCmfNQzAs+zWCgbcxh7Zcwi8i0ib88o1TZo2KcLVFvng5aZf23QPy1N6O0ftklOMsO+iafc/v1Peb493rBLJn+yJKLOB/tTP/15mAetTfXwP2aTETxYiMUejqFRKaZlsvfFmcz8YA0iS0BKjv4O1RFWKxNbOSgZSDGNuSbv3AaQh7KwfmWJc4Q8S6HkPvY90HS5L4eUfGVGpIXZAXCKtz/dwabwdGpHT+5TAhqFxDCtbzH/ifDmXgGzOgjtHBthF8JRP7lflEP5Iks5rEZMiyF7b7g2RPO5Ya/f8TuktGvwTWaHGmW0fe1ir+pEsEQ1LK+bQIKnuD2gc/WtT4xyfzlGJFKTipVVC9RMNO85BZ
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74285675-ea63-4020-e7d4-08df511ec26f
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:21:06.5455
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SsE9Rp0SiJkPMGJ03jVmAwUuLrRDKoiN3btsEh55HE7iucMI0k2eeCgsxY5+xXxjEsHcFrarBOIranw3UHBJrhK+ECADFTXHdJnW/59jBNU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR04MB6953

Looks good,
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
