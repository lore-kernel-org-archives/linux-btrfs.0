Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796903780;
	b=lQIt/rvI4rMF2bwbik0z8PshbHhkwFmiUD6W3CC/TOiucrGc/87iI9Pl9q/a92LYMSwl
	 rvR6vDOg3vFKxIkK85t6kipJp2kZmWOX+v/I43NWNGXnCa7ZlthgvUCTRFcG6+APvlRCQ
	 WWVX5NVdXbulN++AhJ1Fg9FGRMd/JNMeS18Mn7BIIu6NHvVSDjIAjPzmNMbLT9MR4FclL
	 Qgo/mI8CRaBhm3hhmPVnSDXfkzo3P5IzCyRB85CyhsuNkK/llvPJw8UyoHbClYhe8kWDj
	 G+kx+/I4StYn5iRjP2c3QDCROXisoYV6w6xhiv1Q7DrYbn2vULUNm1CEpQSNReY7ELA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903780;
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
	bh=ard24IKMHyWg4S4n7ntJvR1uBAXxhDyh/rGuzPDSDgc=;
	b=uCAuE9Bh5rBadLMwp8OIGSmcSxmFhz/AiB0XiE09P0Sapaxrb/1dzBaoUl990eNDaTmm
	 X5uoSMAOBbOXqENpEm+F4pDd+IQDHP/aqbKpgdlhKpfiqW3nvj41Hccwm4wSHBFkZx9Cg
	 EAeHOUXqKwdKTsB3lOBejNq80/Hn1jto+a0z/DlH+F9QErCpkefKmD+zlPXmauocTWPES
	 hqQRgvE5lwGwg6hfnME0CDTBRbxqM/9OmLLkltSxV1OvIL+pk5N5kLD1qm9afOetmbyBS
	 9cAbcemj2hNDM5VDeXdkfJu7bw59iNg+HrPxWYGLEvK6Vvr4IF1YCLUpotMyWEObrAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="MX/f7zkN";
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="nKkiK/l2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC09606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 11:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=MX/f7zkN;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=nKkiK/l2
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796903779; x=1828439779;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=hjo1GPC1vavF2BO3lqKdFh78xWUSeVIl7ljRa/CpBaU=;
  b=MX/f7zkNrF048D4qDZJXTYmuR2oLLxZKUnatXmb5ISR7vvyfpPTlX/vF
   g5qF1ptZ7sFR4W9dxh0t/z9snf8IANGfBenNViGlxJir+usHYllTDIC2A
   kqJ/+461+jKir9hFpcA9EvxCB+u58fmQ/56KHvbD1xx2PA8ApzmD+dvFV
   D0pMRRF7vivqTAcPnqnkThron2WULC0MvFgL6q1Nd30OoZU2s/bV1zHVI
   /0h34ZAn2o89/q4EpfbTZ+nZ//qwGclBBiN1h8pgzpPX3N0qKpw9JTIcx
   hNpjVs7n0ZY1kYpDxyLtasKdbMeAV1grSFfO6p8ju7k86VCJf5FUrZIzy
   Q==;
X-CSE-ConnectionGUID: JwJp+8i8TsmTak44dLSZZQ==
X-CSE-MsgGUID: dc3FVsfgRteME+6Va9L5Qg==
X-IronPort-AV: E=Sophos;i="6.29,89,1794844800"; 
   d="scan'208";a="158728824"
Received: from mail-eastusazon11011021.outbound.protection.outlook.com (HELO BL2PR02CU003.outbound.protection.outlook.com) ([52.101.52.21])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 19:56:12 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=puNwgujDwqyHGvSNoJEu2bDPIt3iveamcAoGU/VaaVstU/sGOOtZ92kafnmp6Z7sTIITp+y18bFSqQNXEWTkv/xcweh09HQUV1BP24X+qnHCHl+jSnSPMEIUU5GBSsY7oLb6RdkpAM+sQpnyVPaeyiabuqtcTZHixY3BL+Z3FBmr0EP7PLae5MQAacjj3XIcCcIO3/MJ5GSe3TG3Gajp3hErnLJ15wmU+Wv6Ulxi6kG7hFWQPiPI9nQA1a9RiXg3JgVeCFpeF4nTkCgcmuHZROUvsAlUVuw+0URSegahGxUSJnhgO5TcvZDIYlqQjhxqYZQ8d4sLujaXDDijyIFFEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ard24IKMHyWg4S4n7ntJvR1uBAXxhDyh/rGuzPDSDgc=;
 b=xWEy8tgFahL4WLfskQrsrMN1gRmXlyZKCJcJe+lIpiuwxit8nE4GDS271pZypDUxm99L5dnbAxyVaox8W9nTRn92rN0ZDUVV753qATfWJZcgigXBkzzI2av1tp7dB1K39jUcuAkT4IpH+ZkJq68WwLbJNeEKxstLczSTWUkngifiS5hblOvx2B6AAyZq7tpXBfBM7V791ds8XlR9GE5pcStixFdPBDc2SEmdRDTYNtmWB2sGVcgLfBlJZ5rZltsWcUUoJXIgXcw6sxRQYh+WjELt2JREij+EIY1CzxopzT72QpeKlxIctLp0iRHBFoht2JLMgW6c9HEHXB1BTyS35w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ard24IKMHyWg4S4n7ntJvR1uBAXxhDyh/rGuzPDSDgc=;
 b=nKkiK/l2l2txzl/pgbQVgUsNmVHaHr+L16fv6hxW+/Z6jgF7JkPK4DxI9iNQz4dRd+udoNybBT8CUj228+TL0Xj04Tp+y2OsVvjQX8Aa0wyERgFZVQ0MVDV74BrAC9I/8Oqnx3WBYL5Mfoqkm7hg8+owB3UniXR7I+Kwo3NKs2A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by BY5PR04MB6582.namprd04.prod.outlook.com (2603:10b6:a03:1dd::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 11:56:09 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:56:09 +0000
Message-ID: <4027cfdc-f8ac-415a-aa82-1feb513ad2e1@wdc.com>
Date: Thu, 10 Dec 2026 12:56:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] btrfs: zoned: keep active zones for a metadata
 block-group switch
To: Daniel Vacek <neelx@suse.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>,
 Damien Le Moal <dlemoal@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>,
 Qu Wenruo <wqu@suse.com>, Boris Burkov <boris@bur.io>
References: <20261204143939.2275221-1-johannes.thumshirn@wdc.com>
 <20261204143939.2275221-2-johannes.thumshirn@wdc.com>
 <CAPjX3FeVeJwzPSeCGjwk0bS7yA3zhFOGkE2aB+ofCMfixKExpA@mail.gmail.com>
 <11e3262d-c82f-4aef-bcb8-0c3e2026e2fb@wdc.com>
 <CAPjX3FcDUoNrB6MXC4VYHd4_q=TYYcJJuc96xx6MiG_vLFkt_Q@mail.gmail.com>
Content-Language: en-US
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <CAPjX3FcDUoNrB6MXC4VYHd4_q=TYYcJJuc96xx6MiG_vLFkt_Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0148.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b8::13) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|BY5PR04MB6582:EE_
X-MS-Office365-Filtering-Correlation-Id: 5da46eb4-175a-4978-8cd1-08df56b49455
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|10070799003|19092799006|376014|1800799024|366016|23010399003|4143699003|11063799006|22082099003|18002099003|10067099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
 HuJz69odVH6QGv5A2bfr7Aw7V7XP6xbvsOaitTtt1CNuLhBBTzifsYJnwqP/q3se2E6rumF24ZcqnaxJUmWKFqVG8s+Fvtn06/HKIDvim5732RstmsZc8INnEJWtZ6z08JG70NCWW9h0y2RFs3FaNcNAlXMwrC/WugdiCWUWkmWBEcjM5U6bt7N1RnWwN0awJ3Tl7R29SJnpoLXUCz3jrmk55t19xNYQ27Sc74R3RQPsJBRHx0sy5mqkweD/Z9tYoxt/7ssDat674PbF6BnaFKIrXi6olvFPcm86upYqZFD1MLrS6AsMdr0KwcEwfBAbXGgwfdHVNvXJIp3Rwyo+R3P0VgqYJc7FgvdOhqcHLntLuLEhNEud1yWM34EpHrEEtmN71RV0IulopWYVljAoVos6NKy5oixlPCpQvGUxtPNqNKaAqVf3dK2VykDOF0PdhoDBa4RZ3yu5MltqIfZ3d4FoLnJDNNpxfOgVI8NjT3yzj/dihZL/CoFOGxtEuhUVuB6HRK9g8CruM/1HtSHJstURESIrgzefKLJJ1tb/M9XsydIGJjuG1nc9likTAI0R8Tf5nPZBEnGU4ibhcdKu0skMuYzeqSfimVQ7jm9G1q6wXsXShlhk+gVLvAfQHip2j5ceSRANPGbflVWGYq9L5yyo8pohy+dfEnu/25f9I9Q=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(19092799006)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?OGFoOGU4N3hST1RPSXJLZEJQM2ZjdEJ6ZDRPeGE2NHFEUkpnLzIvd3lmVGd5?=
 =?utf-8?B?YnBzNVg0RDVmNkFlYUNVcFBjbXRHNTRObGZFZHdWTWg2dGg0UGZ0MWw1M0Ri?=
 =?utf-8?B?YWlkVHhBS0hVRzVacFpnUk9CcFNLUGNGbDZHdEhha1c0T1JEeW90NUZZeHU4?=
 =?utf-8?B?RTFFSVB6ZFptUXM4NmZVL3lqSXl0eFBrL3RMRmJjUG9oa2o5cHpURXoreVkv?=
 =?utf-8?B?Qm8vZmxRSmRxc0VScUV2UlhRcld3eldjbmc2RmhtbzdrM1hHTWVMbEN2RExN?=
 =?utf-8?B?d0RBWTZVME90U0RjeFRzWjdFVnQ5VElLYWFCWmJyV0ZDVmZMc3hKVVk0R25P?=
 =?utf-8?B?Qm9xS2s0SllVK3Q0TFVtLzRDNW9yckVoMksySVYyV05BN3hHd1JZRk8rSHk3?=
 =?utf-8?B?UkZpRmZMRTk2L09xUUtlZzN6ekcwVW0yWERRR1hKWDNkTmFsREhQTS9KcWNP?=
 =?utf-8?B?VmRQM21malZvYVhBTVU1Z3ZFQzN1RkRuQ3N6SnNCL0VQN0xQeVFZMEY3Sklp?=
 =?utf-8?B?TW91a1VMZjNoRS9oUGF5WkZrVEVOK29LNTkxUlg2c3h4b3Mwc1E3N09tVDlx?=
 =?utf-8?B?NkJyeEVDTXlIc2QrZktwaVhicWthRlV1Wk1EVWpxSGtVZzZ5NUJ6WWljWWxS?=
 =?utf-8?B?WFRtSXRxajBvQ2huRzlZVy9aQjlQSExjbG42ZzFWaEdEclJ1RDcxMjZTak9z?=
 =?utf-8?B?Z1VMcG9vNTVhbllrZS9ORlNQVVZTZzJrSEIzZ21iTlZ3NmlqRFd1RjcxNnFn?=
 =?utf-8?B?TG41MG11ZmZQbGs2Qm5GT2NIWXJGK2wzd1RNV3kydmdScEtlc1BvMitJTDNE?=
 =?utf-8?B?OWNQSEN6c2tKRVVjQzVDYUlHajBueCsrb1d2UnZlUDhtRGYrZ1U5cXJIMmtN?=
 =?utf-8?B?eGppTDJOWFhlRnR6ZXV0YlYveUVIOHhSV0l6NkZjMmNNWm1qUTJpUGh6K3hE?=
 =?utf-8?B?WUxEUitWcktSZmJZdEcva2ZEeGVVS2RMeERYRkxYS3ZETURyNjFmdnZnd0J1?=
 =?utf-8?B?RVdiTEY1em9hS1RrTjJhdGVkdTZPb3F3WExVeGxudVZWWWllQkx5MHRaT01S?=
 =?utf-8?B?Y2cwL09sdjNPVkNyZSsyZS9makdsb2ZkTUZLTTlncTlSNUw0TEFMYUFvT0po?=
 =?utf-8?B?cnRRa3Y2VGhraG5aSzBnbWhYNHZvK0ZrbVpqOFpHZ3FkUndPb2p0Q015N2hG?=
 =?utf-8?B?OTdPZURjOWE2SmJxbTQ1VmxnMmM5MHk2RUd2ZWJ3c25ldzdPZGE2YVFxdmxx?=
 =?utf-8?B?ZGVXajl0NWEyRU5LdGJFOEE0cURCTmt1Zkl1ZWZsVkVFeTZ2VU9IQTFHam5v?=
 =?utf-8?B?TmVCSE9SbjE0L3RHaGJtdUtnaTlNR3pQSlVudkEvNzZ3QThsSDdJN0FVZjZT?=
 =?utf-8?B?emh6TkdpM3hSUXZ2Tk0zcDBic21QTnhMNUlsM29jcW01aGJBZFRZMUN0OWJ0?=
 =?utf-8?B?VWRsWEYrbGZQWWt1RXVRZWpKa2FjODZUbkFVZGo5VmFZL0xMRjdmNkFqRmF6?=
 =?utf-8?B?bGxOenJpMTZhNUVoUDlYTllmWTUrNnJhUjByT2YwcUZ2SjRnWGVUSU5Dd0dG?=
 =?utf-8?B?aU1GbjF1VGI2OW5BdmpJd0FJUXFiZEJneDdHNmx1WHI3d25kWFZjMlVXYXAw?=
 =?utf-8?B?K1U0K2dmeDE5WC9zVEErd1hjVStvckdrb1pjSmxkUHp2Q3F4cEx4TkxVRzVK?=
 =?utf-8?B?K2tBenpGc1lNaUt5Z1JVdTFJYXAzRWozcHdtbTBQQkdnRmp6QnFVV0FTY3p1?=
 =?utf-8?B?MG9UYlRnL0dUQ2JibTF0NWh0T09lUm9oZUNTdFMvMjc4a0JKNG5LV1JqRmg2?=
 =?utf-8?B?YUQwTFd3SGVXTU1MRDh0YUhvYllzQ05Gcmk3NDdHOGdsVkN0OGJmYU90M3cw?=
 =?utf-8?B?VUFQU2kwRHZtcUVQOWlOa1lSb0ZVNFZNSlcrUkJ3Wk1JaGxFLzhDbEVqYXZ1?=
 =?utf-8?B?c29iaE9SZGtpcERDTUdXUExRUURkL3FEWi9wYTJCRFhMckx6bytVZGQ5cTIz?=
 =?utf-8?B?TGlra0pnZjJvSnFYNGs4QlVUaG9laHZxRFB3TXpTK3BSWUN1T0x4cENuYjRn?=
 =?utf-8?B?c3VBOWlQUXNDNmtqWWQybis1UWE2d296bUlYNmNjQXZHZmg3QVE3T0owcWhM?=
 =?utf-8?B?Tld5YXIxZFBZS0ZvaDZGSHZ5RjFpZWcyemJ6cGVJQzVUUmZwcWVrcmpJRUti?=
 =?utf-8?B?bGZqUkQrSWk1dWpzOGI5elQ4Vkd1ZW14QUZnOHJrbVozOS9yWUhYTExxQ2Qx?=
 =?utf-8?B?c0g5bnQvMTVjV1NhUjQ1dHkyb0VLa3IzaFFLY25FRHhZdE9hdHFaeGV4Qk1S?=
 =?utf-8?B?cWhZR1JKdTVyTnkxdWZNcnJwYWk1WkMwNC9ReStSSjcwQjBHSmN6clhOeHRx?=
 =?utf-8?Q?v+bcr1ZiAq7EApWZRaruJH6LFJjMbgSw5hSAjY2YWlH9E?=
X-MS-Exchange-AntiSpam-MessageData-1: 4UgbE15Ac2wKo4pXHRWgt4p6Rr0OrZUg5w8=
X-Exchange-RoutingPolicyChecked:
	HbUdMNc1QxQM9SuOAy1DNAFMVbUfYMCoRwpscia4Z7eY049MRtoxdA5fLrlcOTx7o7E1AxKdHDwBsasBn7eLDUslmKJcQj4EB7/dbd6dGySTDY4/pOgcc0J6ud5cn+iVdzRgizrGv7by9zWIGyHxxd74VpJfdJ5bGanjC5oxltoPZgHPVQJ/W+aF2ntPIkwNaQl5fK5CqhtqsqZCEGRx3XV/VFWkdajRjCsi5lKDYTgP9aZFtfmAC/eUP1tgWWcHkzZKmx4T1VVGdfuR6Hq0c6u79ZH1Bn9cv83oyb+ArbM1xsNHOi8gXI03NLGdA3dCtfi7FTr1OjDqs9dkasYcdA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	NPMzf5c9W4qxQwU2WCjwcPHuvrcJDMcOUqn/kX9kDEG605k0S4emV/5vgrsxROufWR6qaPHa83o/1qdu+as8jaynpR6woI0uFrKKUnGwx4E6N7sdHmGon7Krf2pkiBhQblrsyblfoCHqTCYUBFBJk/k/hhNq7VBUu8itoXHI8llCOwRpwOiSDX5EEEJBCbYKWYsCp9s9YL9U1F7sJ+yQ94Iahi/K8YX6n8MMF2TAHPbOzsS9DSAmiVZ0sRzvW9Lr8wOS55GLfCavVlCoCwqK5b+7S/g53PmPW1dAoxFNoQIn2M4dBvf8B4dvwigi/4fnl/6eT1G1cQ/sGNYH2wB1Z6PrO7+JZWFZXMfY+SdQd6fGR7vLrBnye0qrEx569OqMoJKRdMPjx5dvrBpZ/qJ2tM+4yoYUbDyCkozgppvg1ZoDjWhilAHEDFu+SnMP3T7gRygZSzpbNVRe2kawzIIwPProQHt2uGLIWw0D5u+z+GZxxUgT4Zlwi/qUHWlRX0d4l0ajyhJ/uKMq3cC3DuIsNgcr7jM1fSQIhh0v+55F8wL37e5RWb46STjtQbV1bbEbHP1GZiBI0GuynzdR3eHSlllD4AkeTgVb/NQ+BoPXqsQ6D+IcqikAyiks+3bR1XXz
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5da46eb4-175a-4978-8cd1-08df56b49455
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:56:09.3590
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W/uhefHKeIkz3MECeG+VDVdJULWYuVIcfPNzC5w3VS8i/uwigkNd3ohazrGUZeUeKTJeEbRdQF4sKRU3sC9Z7oo4GFeurBOlD/wd1m2J9do=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR04MB6582

On 12/10/26 12:54 PM, Daniel Vacek wrote:
> On Thu, 10 Dec 2026 at 12:45, Johannes Thumshirn
> <johannes.thumshirn@wdc.com> wrote:
>> On 12/10/26 12:40 PM, Daniel Vacek wrote:
>>>> diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
>>>> index 23c79191a7d8..046bd120b4fc 100644
>>>> --- a/fs/btrfs/zoned.c
>>>> +++ b/fs/btrfs/zoned.c
>>>> @@ -2763,22 +2763,32 @@ bool btrfs_can_spare_active_zone(struct btrfs_fs_info *fs_info, u64 flags)
>>>>    {
>>>>           struct btrfs_device *device;
>>>>           const int needed = (flags & BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
>>>> +       int meta_switch;
>>>> +       unsigned int seq;
>>>>           bool ret = false;
>>>>
>>>>           if (test_bit(BTRFS_FS_NEED_ZONE_FINISH, &fs_info->flags))
>>>>                   return false;
>>>>
>>>> +       /* Keep enough zones to switch to a new metadata block-group. */
>>>> +       do {
>>>> +               seq = read_seqbegin(&fs_info->profiles_lock);
>>>> +               meta_switch = (fs_info->avail_metadata_alloc_bits &
>>>> +                              BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
>>>> +       } while (read_seqretry(&fs_info->profiles_lock, seq));
>>> What's the lock good for here? I fail to see any justification. What
>>> could possibly race here? What do I miss?
>> Apart from one access (in btrfs_check_active_zone_reservation())
>> fs_info->avail_metadata_alloc_bits is always accessed under a seqlock,
>> to guard against the write in clear_avail_alloc_bits() called from
>> btrfs_remove_block_group().
> And what if that write happens right after the read_seqretry()? I
> still don't see how the guard is effective here. (not that it hurts,
> it's just useless, IMO)
I guess you're right and it's useless. It's just the pattern I copied 
from everywhere else.
