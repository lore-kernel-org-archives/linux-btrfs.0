Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796631492;
	b=NPQ3QLzWXfv+GdYaYllA8JrP2Z6xa+OKkQLq8tBNHnR8a82IhO5dCUK/TrInRxnPyPUM
	 Gtm4YfS1+r3uGxHRZk3SkEe0lxeyCjHRLDDNsvChU1F7UZSzRCxBoCLbmMGyAhrev+sno
	 /oK2KbApkbygQs5qFM4T6fk/EQLiqREbYQVAGzsxSBqvsafSXk2uuL41bKL2CxVsWoHxs
	 iCDOwgay2/kihLuZPFhedUH0ZTNXBhIxepOQ4gD6mlHUrfVtuWOq2PLSrIPRD9GKS6vfW
	 CNW0yR8Mlgjz5+YWCcHr3jfXOGVV0zTMF0jzHCvY+TYXAYKbgy8YIdUK5YxBrwgpTfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631492;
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
	bh=RSQNQuw+z5vnUWdfe5YxihmQalnzrVGxp0I/XWiUg0s=;
	b=bDV+XhS2rKVsnMUqinQh1b9wgWNjTavRRoCwpeUZNvZQCWjOobTnddxE5bniDwmqSfzl
	 bnZ4bUIJeieWn1slmO7b0+FlB0RBqL1PSIkNdUoyaFz0+mz568Rd5eK/S2piDKzzyUFyQ
	 p34KWVsfAaiGzUTjQy2Qi+HPMHfaiXtKbfAgs979pE90YCEfbhsNS46348OOicSYevOqZ
	 C+qjrf/nuwESPvDNxPjZzYIqUrFnQ7yPU+pLvnmEBjanhL8tjN/3Mqsc4Zlp24xSQNJ1G
	 XL0u60PiGsZ45GK8Dz6ds9+vkRYVrOeiBi9Y7f97koZp5Aj6n4cKuCqmW/ghHqKpdBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ROh7OiOl;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=a1axCzVJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F13B606A31D;
	Mon,  7 Dec 2026 08:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F13B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ROh7OiOl;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=a1axCzVJ
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796631492; x=1828167492;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=DUvAgMYvamJ97E2I7cZ5pZrOeFqq3cWbFrqtVkRCevo=;
  b=ROh7OiOlcw1egnttbgzjX67NIElrCFRJ1e7W7AQwJv/MZfwHEXmeDVBt
   zZJg9f5n9BDoq/stJ3Y+BiUHUvMyeUmece2VpXDCm1b+XZYlMQeX6iXmR
   LCIj9mwbQ0pSNpOx7oWf+sLV4d4sD/XYOfb5JOdAHx6RNCISDPlQ5JDL0
   jowQH2oFT4iQKdTkjAdPTfvWeV2ThGFUTlXvuaN6FRvljAsR+BbFOBOsL
   Dc5yj+RKSPo4n1e2sMFiSfb42XVrg8gVqfugKc+JUARF8Sq1Q8EQ/8SwV
   83GsJuOIOiqidVlqUjKE438bPoEsT7Ny33RAELBSvgGS7MIQPHyuCHGC7
   w==;
X-CSE-ConnectionGUID: LHtXJj7+QSeoRBMH+AS04g==
X-CSE-MsgGUID: yS+f3EzdR22uSTcJJmdXRA==
X-IronPort-AV: E=Sophos;i="6.29,83,1794844800"; 
   d="scan'208";a="161040006"
Received: from mail-westcentralusazon11010037.outbound.protection.outlook.com (HELO CY7PR03CU001.outbound.protection.outlook.com) ([40.93.198.37])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 16:18:11 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EiH/8YEbaX0c7qNRatpayD8/JVz5ZFZut/70/vcV27YCea/sYanMDGP/VmiNUgOKA2rdbvTco35vHJUQudSQjPWYZB2kQwIUGJaeOurocTk7UVJ1jqK+5Elsj7hEmBbSsaSTnAWvz9UCp/jUtybos/6L5XE1VrISby41qEPvMgAfCpoEf4gPtGHtRyMzsm4nMbKmRWblGewuFDCSFJvW+1ZiQduW5RYKktuxyyTSQhA9/p4+cBWuuODymcvmbIv+P1mZXWouAFMcXNfxyLhcZQIfjDyhLGaF+V/RBJm4s4apMZNeIWifyjpbneGRQmHXmutbhjob/sYxagJSqo8XZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RSQNQuw+z5vnUWdfe5YxihmQalnzrVGxp0I/XWiUg0s=;
 b=hBMtUTqZGw0iVhty+OHt2cmtrLE9SDLIhvu2hKWSAMeQQcXLs/PSee/GvJiP8nHuWwkPeGquMaPnbdAgQByNpxhCBJ7zgzZY9WvzbjCjxioT1mspcoMGqHysti0lvQ/6kAMJvU/r25DXsFo4lwohn3w2iPDjE3KLP8Ryz30iG9Ab/JWEmek19t+ZbseT31YExZ7AVZjwS4Lg2XhUgFoozXrYndXD2Y7rFmXDkzFCbD7FZi/AWl9WLVP1LyqXxi3O4sufeRhoORiNHlwp/PtBa8/vUd3TSH4Xnbx2SL5WxeXAKmBFcldxyJYpUyuy/68mKmzHAw5qZHueGLD8iywmQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RSQNQuw+z5vnUWdfe5YxihmQalnzrVGxp0I/XWiUg0s=;
 b=a1axCzVJbEOxSeM3EU+cN/Q1okL1EL2vnamR355eOEkbO/bl1ub3Z3XF94j1YdKdy/CMQJOscpHWTPAi4EAoJv8GUzQSK223pMQuO1Kw21hSMwW+qC/s+bhk/R0BrWU6NsnYil1jrG8+J20vrNuAGNJnOdSBs/HeL6F15vdFUsc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by IA3PR04MB9254.namprd04.prod.outlook.com (2603:10b6:208:529::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:18:07 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:18:07 +0000
Message-ID: <51050f1c-5677-4ca4-afaf-ece6d887397b@wdc.com>
Date: Mon, 7 Dec 2026 09:18:03 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] btrfs: zoned: btrfs_commit_transaction() aborts with
 -EAGAIN (-11) when active zones are exhausted
To: W A <waautomata@gmail.com>, linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com, naohiro.aota@wdc.com, mason@kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206161017.50644-1-waautomata@gmail.com>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261206161017.50644-1-waautomata@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0259.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e8::9) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|IA3PR04MB9254:EE_
X-MS-Office365-Filtering-Correlation-Id: 22cee9f2-9d88-469e-41b8-08df543a9fe2
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|19092799006|366016|23010399003|10067099003|261028144727099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261021135927099003|261021121427099003|261022075727099003|261022113327099003|261009223027099003|261022105027099003|261026140227099003|261026121527099003|261102123227099003|22082099003|18002099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	duX7bxXSRXBTWFkSxJvZx2iMr6S7ENBbWgIu4/WqYUO9O1+2Ig+9R84taBRCj0I/U46bMZfCPiGWBVKITJ5uD0JdsBQRGPxq1WIFDybD9bvkRCjrCZa94R6WdQ+3E3OD3o4yPuKloJxVgVw9y4jkmkYRrlNiLV6WScOt4AeOKtlxPgXTigr/vwsH8MKlLcmjygHxYWxXblbozYiy1FC8/b9OSMHniF61lLh8VT66GdW/K5qbwYixw5qLRQvr2khiopub/eM0vUtASHBmqsU+nlHOTgs/0xOPXrrYFGkPyBPYlauDmJec9KRVVfcghnAjNugCVx3AfVQxdv0144Vb2GvxsrwiEA555e6jaVFwcMlR+hB6dcpPS5imVteg2ZGIDDlHUJEjOh1OuJUv5ME4Axz90GThipwRVoPOHTAFLY0mUkOYYS0e9clOltsp9fY/cer/KKJHJEr8ahU+7pGMi92tcDi2U26bWePKHHRPO9YX8aRmkcltvFOXp8qb44XOWPeNu3mjOfgQSfBnZlsUQvUdobRAbx+Pi04EtESgCN3lvuViAeXXgbSAE7gp3Og7C01KzsfAURtrzRPlMIbKY1lBQg5vorWOCFTLoIXY8Ns1w1zS01KyM8QfFt4M00wW
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(19092799006)(366016)(23010399003)(10067099003)(261028144727099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261021135927099003)(261021121427099003)(261022075727099003)(261022113327099003)(261009223027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z0dEcklsa2RmNFVKUVRsdU5ESXdLVWpZWnRyYUpyUXpLQzRiZFNRdHhrbDlC?=
 =?utf-8?B?R3hSVHg2YTRwVEVWeDh0MWR5dVk1bGc4Rlp5V3EvTzNiR2xGSUFabGhBemxY?=
 =?utf-8?B?RnlSZUlmM1RUcDRDZHRnZ24wR3pqUlA1Q2JpNlE3aERtQUkwbDk4MGhjL1Nl?=
 =?utf-8?B?V0RBOG9TU3JGbzVlbHRJdFJMT1ZPOFFhSWtHK0ZNSGt6MWMvUUxyelRLcE9j?=
 =?utf-8?B?RitObStxKzBDNmVlM2VjWGEvQUF1R2U5VFU0NHg0SXozSDBDeDZ2S04zSUhX?=
 =?utf-8?B?WXFoaldKMW13eE8yUXVnNHZ4VGszZkpKcmsrc0V1Z1dXd1k4Z3lIN3BSaERz?=
 =?utf-8?B?aXhULzdnWmlOZnNIeGFGcDBtbjA0aFg5dGtnSkxzeHdlajJMUHlBQkxnQnkv?=
 =?utf-8?B?Rzk3cy9hd2FGbXlISHZIWXFUakNNVVNjZ0JIZWppa0M2V0FiclJsVmJPZDQ3?=
 =?utf-8?B?UGRad09xdWJPTnVFSHhwV2FzS3RQcUhZd3hXMldEUWZybzlzRU5kb0VDU3Fx?=
 =?utf-8?B?ZjVWYlphcEdaU0grQmgwWXdPWlBYV0pmNSsvUjI3aExsdURmVi9jdE5ubFB5?=
 =?utf-8?B?S25FWUsxMW9SM3N2SkxxeEFrWkl5bExHU0tIUjd0NlFrclVhQVp3WWwwQ3Bi?=
 =?utf-8?B?dlpJS0Ywck43YXBEUXNQWHhiT0grYU51YmxwdkY0R0JCcllPaGtFZTZZQUFJ?=
 =?utf-8?B?ekFHbWxRajFTRHBxWjVMUjRKOFVTMnh4WlU4eU9lMy9EQnVmWnRzMWVHbkpX?=
 =?utf-8?B?Vnd6azc4TDJ0MHhMRFNxZ1NvelJYaGRRZGtwZXFzQWN0OFFHM3ZQbTZXdmI3?=
 =?utf-8?B?TGRaTGorelUzZUt5N2ZEKzNVd2hhV2VpTUJ5RUluYjNKZGFsZmkxWEtNOWh4?=
 =?utf-8?B?TC9IMWNJL1BSbWw2YkUreGJnRnFUemxRamdSd294aHJuVmlBakY1ZVIvU1hH?=
 =?utf-8?B?Tm5WN2x6TnY3UlY4TE9BNlE5Tm56SFA4ZlBBa1ZLQmJKeTc2OUFIN0pqbmdl?=
 =?utf-8?B?bW9PL2Y5RXVsWUpTL0R5SVlWdi9Tc2FFRzZ2WW5LMCtZYUVqNkNGenhWRWw4?=
 =?utf-8?B?SDMyKzRkKzdlTmpkZ2hiNUY3K1dNdTBEK3BCeWpsSnRNY3ZWVWhmVlF2enMx?=
 =?utf-8?B?N3hGTG85bWJ2Nk5QMnZxZEJYUit0TEJkL3JqK0J3V2tkZDdrN1RqZ3FoQUVu?=
 =?utf-8?B?NENYc1pkWG1rRnFDOG9PT290UzhlVmEzQlhqVnYxQ2htR1JjeVZCa1ltU1V5?=
 =?utf-8?B?a25KWnVaUk4wWDgrQ3A2ejhSdEpGdU5wSlM4YWVmRzNkTEFJSnZ1N1ptK2R0?=
 =?utf-8?B?T3pwakF2L0xMYjdrMTZUMncxd1ZMRGNKaGhmaE8vUE50eWkrbHpSR3U0VEUz?=
 =?utf-8?B?UmZOaSt4bHpWVDlKTnVRT3ZKVG9ObFBmTWNTZ3EveldNK3RQbS9ZUmR2SGJQ?=
 =?utf-8?B?QWNJSUQ2aUM2SmcwSHNCdDdMNTB2Z05PTVVRTThKMnJHNnZiKzh1OCsyYXhN?=
 =?utf-8?B?TmtDak5BbDUwMGY1UWdHcGR1VWM1bUNjUGd4L0NLOUF5UUUvS28ybkNnNzhi?=
 =?utf-8?B?SysrT3IxcTlpODdpc0RBN3lXT1dqWXdjWXNXTmRBUWVValFkM0o4VnZydTFV?=
 =?utf-8?B?d2hJNTV0QzhIYXpxa00vYWxDUkdCdkZROTBRenUxY0o4UzJ0eWFIS3NEYm90?=
 =?utf-8?B?Y05rdTg4UUQ5ek9NQ2tRUWxzODZSanJSTkErcUl6SkI5cGZGZytITnd4Umx4?=
 =?utf-8?B?czI1Sk1EUHZXSkhUemY3SVBUU1lPYnJ0Nm9ydFowSFkrM3ExYXE4UGVGYWNu?=
 =?utf-8?B?a05JeVFZeUNkN0ZVUHNIMGErR1dGRVNzRjQ1QmJDWjYrbERPeU1uZCtTUlpq?=
 =?utf-8?B?MHBjbDJJWnJ0UXNLZ0dNZEpZdmloczkvL09NZUI3bzhaTDRrOE1HdHpNUWhI?=
 =?utf-8?B?c2xCN2VXbzRuOU9HQmZJV2FEMnpYVEZnaTQxa3FIWVFxMW5BZG1WaE4ycjJx?=
 =?utf-8?B?V3NrblZkcGp1UkNhcDVtTG1OdjBNK0lydTBQd3B1d1pmNkF5eWVJSk5xNHdJ?=
 =?utf-8?B?a2x2U2pNVEJYa01ZME16dXNwSGtOUWR5R0VQYnUrbHU3amJrL0ViS0tDWHBw?=
 =?utf-8?B?TXNRby94bVl4NFduNWdXck1GRElWT21hUFFjTk5VVWMrOWJDWXVJcVJyckhz?=
 =?utf-8?B?MU9LVDRFc2hYcE9UUmJFWWdtTGVqdUZGUEtSN1p5dmJpMm13Q0o5Z2s0bFBJ?=
 =?utf-8?B?QkcvTjRWVkxLY0w1dVR3UjBBSFNXam5Icm5hL2l6cUFZb0FCWmJ4UUpucHJL?=
 =?utf-8?B?RkEycEh5WTZaM0Q5QlM2NzlHcUtzaUF3Uml0MENJSmtKSmphQldsK3lTMVN5?=
 =?utf-8?Q?Ge2lTazH25HOqnDCsb07deLXlRJdYQ01BBXqw1fKFIubK?=
X-MS-Exchange-AntiSpam-MessageData-1: V1oZFlbOQjUaJfuYnv43FRiv5/+ADCiBryA=
X-Exchange-RoutingPolicyChecked:
	cMnhWhQLA7MRj1a4uxJNdKN59YnWsPbbTCOrI3bTVyPI6jjp25+vCLg0UjKdMJktkDXMCshZSQxt6VZg0fDiyfZhCYhhCjh0DzBkBGTBq8m55mebVdNmLQjUDKOVi05uVCjYb/Jf40rLAfItSMFioN6gaBTEET34TkXlM4bj+PIbR7Knx6bFPv61cF+Pkx/iMKb6cqSuffaLUB6c4TnSJ45JzCIxGZ8KuBrfv+QuWmPGFqE73Bg5DEDD4Z53zAuLgWDNEwPkknraSdC0HBB7jKnf2FbFSK+A1XX0G14SOIH0df70NOMs+HgfpwnYZa8ParcxKnlxktXYLprQ2wOeWA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	pZKbHdnwWh24id87NQfqiSw+NPqjbv+QNuGG9WORnPabAqfM4QccnlzgmLtJJrEuh7HRAVJS13gIPdiqmv+idkaZqdFF436tzi1OOsP3LZPw6z2IQSFkXc57aPBM1Yf0aOKViiiQZaBcm/6o46sLXNT0N5lBz7tavpKKOl/W2Bb9vOXRg3RHnkmHPF2KpYN2ESmZqvAsDoGbfE5FupRd1nFN0oy/RdMuiB5ldaZ7+m0eLkMQV7Y+kLnFaf/ZlT+awpgPXwBhCI8CxB1ampGmm3CiwmVQB0UAjU2i85HrWsn2w9NU+bUh06EP2R0JmF6M/8q9cg8BzWmiLTKIcqYd800ZZS5NJ3WOMUkWX6oxwRCctGiwOm/3qOe7vhpMFcGBuSg2iVo2UTHvs00eIc/tEAnO7CSq7Joa1DcOpQaJD1I+agSFp1Jv1uWTi+NmBSyyjTGf3Gu2CECimv+TiK79VZNkFHJO7ZFkiCQWs9xrWvZYsHHGKAw3uLUYpzQjrt1FrX2h54cXcnQz+WQX/5vCM7kWST0R9hasyLeDmL1K0zvuK/cxq9TlNM/o2xUgxKi2w6sejXobjwEHyle6B8D19UpLIRTsQOoUdDvVWUM9vIlMqJ4FKFpuXG1/lwIK3eJH
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 22cee9f2-9d88-469e-41b8-08df543a9fe2
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:18:07.8252
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gxGz9NH0DppOO0R7HkiNaHposQPZGgftqs1Q+wi7mzeY8Y2AxlHr0Y9hSwqZ0PUDa/0lReGaeK5D0O9Vbx/aGUgsVNu4kMUDdfFGdfpIKwA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR04MB9254

On 06.12.26 17:10, W A wrote:
> Hi Btrfs maintainers,
> 
> Disclosure (Documentation/process/generated-content.rst &
> Documentation/process/coding-assistants.rst):
>    I am reporting a real-world zoned Btrfs bug encountered on my
>    production NAS. The code-level root-cause analysis, minimal QEMU
>    reproducer script, and experimental prototype fix patches referenced
>    below were primarily written with an AI coding assistant (Antigravity
>    / Gemini). I personally verified the production failure, the mainline
>    reproducer, and the post-fix test results (QEMU/fstests and physical
>    drive recovery), but I am not a Btrfs kernel developer and do not
>    have the expertise to evaluate or defend the internal design of the
>    prototype patches in code review.
> 
>    Per Documentation/process/generated-content.rst ("If you are unable
>    to do so, then do not submit the resulting changes"), I am submitting
>    this as a bug report rather than a formal PATCH series (no
>    Signed-off-by tag is added). Because coding-assistants.rst asks AI
>    workflows to also produce and test a fix, I will post the 3 unsigned
>    prototype patches as replies to this thread (tagged [REF 1/3]..[REF
>    3/3] so they are not treated as formal patches) purely as a reference
>    in case they save time during investigation.
> 
> 1. Summary & Affected Versions
> ------------------------------
> On zoned Btrfs filesystems with a finite active/open zone limit (such
> as Host-Managed SMR HDDs like HGST Ultrastar DC HC620 with
> max_open_zones=128 and max_active_zones=0, enforced since v6.17 commit
> 04147d8394e8 "btrfs: zoned: limit active zones to max_open_zones"),
> metadata writeback during btrfs_commit_transaction() can abort with
> -EAGAIN (errno=-11) and force the filesystem read-only:
> 
>    BTRFS error (device ...): error while writing out transaction: -EAGAIN
>    BTRFS error (device ... state A): Transaction N aborted (-EAGAIN)
>    BTRFS: error (device ... state A) in btrfs_commit_transaction:2609: errno=-11 unknown
>    BTRFS info (device ... state EA): forced readonly
> 
> Observed on:
> - Production: Arch Linux x86_64 running 6.18.66-1-lts and
>    7.3.6-arch1-2, btrfs-progs v7.3, on HGST HSH721414ALE6M4 (14TB HC620
>    HM-SMR, FW L4GMW240, 52156 x 256 MiB zones, 524 conventional zones,
>    max_open_zones=128, max_active_zones=0; Data=single, Metadata=DUP,
>    System=DUP; mount opts: noatime,nodiratime,compress-force=zstd:3,
>    space_cache=v2; SMART PASSED, `btrfs device stats` all 0).
>    After ~1.06 TiB of `btrfs receive --compressed-data`, the drive ended
>    up at 126/128 open zones (2 superblock log zones + 124 nearly-full
>    DATA zones with 4-508 KiB left). Subsequent mounts and `btrfs balance
>    start -musage=85` repeatedly aborted with -EAGAIN -> forced readonly.
> - Mainline verified: Linux v7.4-rc6, commit
>    9d6d8bdd5ad5f97fc1894cdf89a6aeb3184d49d3 (already includes commits
>    2620bd97e034, d459ee05a113, 8c3d1c20617e, 5e79f39fbeea, and
>    bcad7df05237).
> 
> 2. Minimal Standalone Reproducer (Mainline v7.4-rc6)
> ----------------------------------------------------
> Deterministically reproduces on unpatched, untainted vanilla Linux
> v7.4-rc6 (9d6d8bdd5ad5) in ~30 seconds using a memory-backed zoned
> null_blk device (512 MiB, 4 MiB zones, 4 conventional zones,
> max_open=14, max_active=0):
> 
> ---8<--- repro_zoned_eagain.sh ---8<---
> #!/bin/bash
> # SPDX-License-Identifier: GPL-2.0
> set -euo pipefail
> 
> NAME="nullb_repro"
> MNT="/mnt/btrfs_zoned_repro"
> CFG="/sys/kernel/config/nullb/$NAME"
> DEV="/dev/$NAME"
> 
> cleanup() {
>      umount "$MNT" 2>/dev/null || true
>      rmdir "$MNT" 2>/dev/null || true
>      if [ -d "$CFG" ]; then
>          echo 0 > "$CFG/power" 2>/dev/null || true
>          rmdir "$CFG" 2>/dev/null || true
>      fi
> }
> trap cleanup EXIT
> 
> mountpoint -q /sys/kernel/config || mount -t configfs configfs /sys/kernel/config
> modprobe null_blk nr_devices=0 2>/dev/null || true
> 
> mkdir -p "$CFG"
> echo 512  > "$CFG/size"
> echo 4096 > "$CFG/blocksize"
> echo 1    > "$CFG/memory_backed"
> echo 1    > "$CFG/zoned"
> echo 4    > "$CFG/zone_size"
> echo 4    > "$CFG/zone_nr_conv"
> echo 14   > "$CFG/zone_max_open"
> echo 0    > "$CFG/zone_max_active"
> echo 1    > "$CFG/power"
> 
> mkfs.btrfs -q -f -d single -m dup "$DEV"
> mkdir -p "$MNT"
> mount "$DEV" "$MNT"
> 
> # Fill 12 DATA zones to (zone_size - 4 KiB) so they remain active.
> for i in $(seq 1 12); do
>      dd if=/dev/urandom of="$MNT/d_$i" bs=4096 count=1023 status=none
>      sync
> done
> 
> # Create metadata + fsync (tree-log) and remount in a loop.
> # Unpatched v7.4-rc6 aborts around round 6 with -EAGAIN.
> for round in $(seq 1 12); do
>      mkdir -p "$MNT/r_$round"
>      for i in $(seq 1 2000); do
>          echo "data_${round}_${i}" > "$MNT/r_${round}/f_$i"
>      done
>      dd if=/dev/urandom of="$MNT/log_$round" bs=4096 count=1 conv=fsync status=none
>      sync
>      if grep -q " $MNT btrfs ro," /proc/mounts; then
>          echo "REPRODUCED: filesystem forced read-only at round $round!"
>          dmesg | tail -n 20
>          exit 1
>      fi
>      umount "$MNT"
>      mount "$DEV" "$MNT"
> done
> ---8<--- end repro_zoned_eagain.sh ---8<---
> 
> Trimmed dmesg on unpatched v7.4-rc6 (9d6d8bdd5ad5, captured with
> device nullb0), round 6:
> 
>    BTRFS error (device nullb0): error while writing out transaction: -EAGAIN
>    WARNING: fs/btrfs/transaction.c:2609 at btrfs_commit_transaction.cold+0x46/0x414
>    Call Trace:
>     btrfs_sync_file+0x54d/0x670
>    BTRFS error (device nullb0 state A): Transaction 53 aborted (-EAGAIN)
>    BTRFS: error (device nullb0 state A) in btrfs_commit_transaction:2609: errno=-11 unknown
>    BTRFS info (device nullb0 state EA): forced readonly
> 
> Mounting with pre-exhausted active zones (14/14, active_zones_left == 0)
> followed by metadata writes, fsync, and `btrfs balance start -musage=85`
> also immediately aborts with -EAGAIN on unpatched v7.4-rc6.
> 
> 3. Suspected Root Cause (fs/btrfs/zoned.c)
> ------------------------------------------
> 1. Partial multi-stripe activation leak in btrfs_zone_activate():
>     Stripes are activated one by one without rollback. Activating a DUP
>     metadata/system/tree-log block group (2 zones on one device) with
>     active_zones_left == 1 activates stripe 0 and decrements
>     reserved_active_zones before failing on stripe 1, leaking 1 active
>     zone and 1 reservation without setting
>     BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE.
> 
> 2. Active metadata/system block groups not tracked on mount:
>     btrfs_check_active_zone_reservation() deducts active sequential
>     stripes from reserved_active_zones on mount, but leaves
>     fs_info->active_meta_bg and fs_info->active_system_bg NULL. After
>     remount, switching to a new sequential metadata/system block group
>     sees *active_bg == NULL and leaves prior ones open, driving
>     reserved_active_zones negative until active_zones_left hits 0.
> 
> 3. Missing deadlock-free fallback in check_bg_is_active():
>     - Normal metadata/system activation never finishes idle active DATA
>       (or idle extra sequential METADATA/SYSTEM) block groups when
>       btrfs_zone_activate() fails, returning false -> -EAGAIN ->
>       transaction abort -> forced read-only.
>     - Tree-log activation only calls btrfs_zone_finish_one_bg() once
>       (freeing 1 zone, insufficient for DUP when active_zones_left == 0).
>     - btrfs_zone_finish_one_bg() does not skip conventional data block
>       groups or block groups already clearing
>       BLOCK_GROUP_FLAG_ZONE_IS_ACTIVE.
>     - Calling btrfs_inc_block_group_ro() from btrfs_commit_transaction()
>       -> btrfs_write_and_wait_transaction() would self-deadlock on
>       BTRFS_TRANS_DIRTY_BG_RUN / ro_block_group_mutex, so finishing a
>       zone during metadata writeback needs a non-transactional path.
> 
> 4. Prototype Fix Verification (Reference Only)
> ----------------------------------------------
> An AI-drafted 3-patch prototype against v7.4-rc6 (9d6d8bdd5ad5)
> addressing the 3 items above (build-clean, checkpatch.pl --strict
> --no-signoff clean) was tested as follows:
> 
> - QEMU (x86_64, v7.4-rc6, CONFIG_BTRFS_ASSERT=y,
>    CONFIG_PROVE_LOCKING=y):
>    - Reproducer above: passed all 12 rounds, `btrfs check --readonly`
>      clean, zero lockdep/dmesg warnings.
>    - Pre-exhausted 14/14 mount + metadata/fsync + `balance -musage=85`:
>      passed (finishes idle DATA zones 14 -> 9, relocates 7/20 chunks,
>      stays rw).
>    - Concurrent `compress-force=zstd:3` + fsync + `balance -musage=85`:
>      passed cleanly.
>    - fstests (QEMU+KVM, CONFIG_BTRFS_DEBUG=y, CONFIG_BTRFS_ASSERT=y,
>      CONFIG_PROVE_LOCKING=y, 6x zoned null_blk, zone_size=64 MiB,
>      zone_nr_conv=0, max_active=14, max_open=14):
>      - `-g zone`: 4/5 pass (`btrfs/237`, `btrfs/273` with `-O
>        ^block-group-tree`, `generic/781`, `generic/793`), zero lockdep
>        warnings (`btrfs/335` fails due to pre-existing upstream
>        `btrfs_load_zone_info()` behavior on `new == true`).
>      - `-g btrfs/auto` (360 tests): 224 pass, 104 notrun, 32 failures
>        unrelated to this issue; zero `-EAGAIN` aborts and zero warnings
>        in modified paths (lockdep hit MAX_LOCKDEP_CHAIN_HLOCKS during
>        `btrfs/004`/`btrfs/212`).
> 
> - Physical hardware (affected 14TB HGST HC620 HM-SMR, v7.4-rc6 +
>    prototype patches):
>    - Mounted rw from the failing 126/128 active-zone state, resumed the
>      aborted `balance -musage=85 -susage=85`, finished idle DATA zones
>      (124 -> 122), and relocated all 17 metadata|dup + 1 system|dup
>      chunks cleanly (`status: 0`, ~27 min; unpatched 7.3.6 aborted on
>      chunk 3 with -EAGAIN).
>    - Sustained +1.45 TiB compressed writes (Data 1.06 -> 2.51 TiB) over
>      ~8h uptime; active zones dropped 126/128 -> 7/128, filesystem
>      stayed rw, zero dmesg Btrfs errors/warnings, `btrfs device stats`
>      all 0.
> 
> Not tested: multi-device zoned RAID profiles (RAID0/1/10 with
> raid-stripe-tree), NVMe ZNS hardware, and full fstests `generic` group.
> 
> Unsigned reference prototypes (against v7.4-rc6 9d6d8bdd5ad5), posted
> as replies to this thread:
> - [REF 1/3] btrfs: zoned: avoid partial zone activation leak on failure
> - [REF 2/3] btrfs: zoned: track active metadata and system block groups on mount
> - [REF 3/3] btrfs: zoned: finish active block groups when metadata activation fails
> 
> I am happy to run additional tests or gather further diagnostics on
> request.
Hi these are known problems and Dongjiang Zhu and me have sent patches 
for this as well. Can you try Dongjiang's series at: 
https://lore.kernel.org/linux-btrfs/cover.1795600611.git.zhudongjiang@fygo.io/

