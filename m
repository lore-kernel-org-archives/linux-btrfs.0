Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796203525;
	b=V+jLz3M7XC/L6/wet1tdynP4aVyYlcY/lvAIzbP/1leWLwDn6f1AK6GNgzroqe4MPvbw
	 3k8qxSj/r50srZ4xT6qalJlwJFj0OOrLMEfhcJI6SA25wlXVHTTHeS8e3witW6Kcxv5zj
	 oDl+LJ5J7aga+mzBPgkfh2chJf4fTlzJye/Yb+fOwCBlUPONbyRRt4qlVjQtn7oxuNfxu
	 eyJ96qFaL9on4Lz1xIRZsDmZHmtrJKfftF7z4kex6vBlp7u08Tb5ptORUDbG5EFg7Ln2p
	 MduHtulJZT1MYBxYqILo+UB1v6C3B4K+YoSgcbI68KAgHso8K1M5WFht9Y1iuIWD56A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203525;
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
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=izNYZJuIoRa1MXEfw6vL2/WWFBcoQJEcJuAPmwxBbPA=;
	b=0kowCd4YPaquPGmn/io5FZux61v09xsaT2P2ppYZP8xph5qQXgY2oAwQ34Xuk1+HQ1wE
	 na+6/o8YznP+u1SuYsid6ERKMjXIkkyGS5UJhksuKeZOnNlyJxaPGb+YrC9ADZkTtcZwu
	 o0SR2wDMDjpA3L1E9KXzZBO32zLyZIPhrr7nUVSAC6L8YtK5GKxjUOj1+XAr0XS/IpFBB
	 z8LxqbqNThvTEbmiT6wpAedXMNf3Pevi5mK00QV5BOh7o4/HPx+KkArHAJDdAjKbunBZu
	 Bl+Xegf57TwB3AS7l2+/Gi9seOB0NoChxbWjuTf0jO+u5EQGWR/mxFi2muUsukFC3bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=SAwz2Z+t;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=UiUiBsSV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2488C606A325
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 09:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2488C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=SAwz2Z+t;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=UiUiBsSV
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796203532; x=1827739532;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=HZ6wn5PoChZ+TVthn+9JdRCierYZQUuLWXTVM8AdZEk=;
  b=SAwz2Z+tO3r5s9p4SEJ1G5P0UAQl7vfwNwmwznASkLCEnL2EUTu45CGG
   4vUlQxKgkmpKWhisbqpDd2c9u8eF4salEUE5pF5Oc18NRs+sa3zWsYnle
   mgpe2Gyu++w4V8J4LB1uV8jOlPvUQ8l3L6JTu0/EzJW904etmDyl56ZIZ
   xhYoTb6sDfKRGRaZiBPNmmLuWfVc0sfmyku71RBThMg9pd6engeguzgEl
   hQI4a3en69XO+/0/0c5QUNi2ZOyKhx+5OfbJbGJ6zs7phIL4VLginqCSg
   efsL4SKOclJ4r0yFSB3DK6peD/cXoIDJQvpdqhei61OZFLJF3qEOP4EiM
   Q==;
X-CSE-ConnectionGUID: mG0SRK2pQ86tQg/jpowYSw==
X-CSE-MsgGUID: zRgM++FIRlCz50aCoELEsQ==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; 
   d="scan'208";a="163278251"
Received: from mail-southcentralusazon11012052.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.52])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 17:25:30 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TcFdL3swlWrwcD4aaSV7OdB6U9oxTziy+jwSkxwuycoFa7ea3S+RcY4VEtQBXNLi1xJnQqJt/IwHe+nH0tZiYhP8q1EmHusiZLdJZiOSAuF6vtqTUmziXTs1Ikh0Y2xBWfeY7FnGiaGtHphsF1ZSHBI3hiYJhQY+Aj47g2xJ/Q7VND3mKN/i+lSOQQ6CQezIsk4e16+yv1wcJtQ/CNpCLkDnkfm3HWUpU97sLahfdYoqsKNVDlx1SUzm+bFfA3PCw/7uywERPGAZAFYME5iNC9b4U48W5HepJ5xipCNID34S4dnsliGnFT82q0nXE+iRUQdO3yIUfMdsFDH2RnOOCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=izNYZJuIoRa1MXEfw6vL2/WWFBcoQJEcJuAPmwxBbPA=;
 b=iV2lrqCu2KQt1BWG+TUrps7byJcbLf77r5MsuT153vBMDMNuWkOlcI0LCphXFWjuemKZBM8Qig/tsmL0g0ZhGiAz+VEToSJvkTZUXZWmBPdIhvZJTAv2iV0rEsqBmiTwq9VhjONmDHu+5+p5RG5U5ytOwSKWGgghyq1OmNkz0wPX550JWgeBOBn3ju636CGmTu23BMOYkaYpp7Px77yAdy9RcU9X/Th5JKGiGZqk1Fbeate86R/nLIHaSakjUsNT2XIOtzK/9ItGRgbCntN7C0I4abYtqbmL2PMwFRlNIR9/rUjP0h3nusQ2zk5zHmbjTK22NWXzE/nL6f/kruYBMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=izNYZJuIoRa1MXEfw6vL2/WWFBcoQJEcJuAPmwxBbPA=;
 b=UiUiBsSV/nIpTqe1sq5gQZlZxnh9KbPY9cDdHza+PqEpBCZgmrt7Uc7mbbY/pZFbNBhVWgJ3ekIy5MPn7yvZ3RjSh/QwHVD7+lNSQQLE+Qmkgv9DWk93qmEuSyD2uVTqufAXfjYmXY9bYin83Lmt3pcwQZ8trSVzsZxSQx7toTU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by BY5PR04MB6454.namprd04.prod.outlook.com (2603:10b6:a03:1e1::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:25:19 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:25:19 +0000
Message-ID: <c8bf89d9-a93a-481b-a260-b9f4c61a016a@wdc.com>
Date: Wed, 2 Dec 2026 10:25:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/4] btrfs: zoned: recover active non-data block group
 roles on mount
To: Dongjiang Zhu <zhudongjiang@fygo.io>, linux-btrfs@vger.kernel.org
Cc: naohiro.aota@wdc.com, a2jphilipp@gmail.com
References: <cover.1795600611.git.zhudongjiang@fygo.io>
 <c543a0d6c901fa781c6ab2db4db102691183275d.1795600611.git.zhudongjiang@fygo.io>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <c543a0d6c901fa781c6ab2db4db102691183275d.1795600611.git.zhudongjiang@fygo.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0062.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:49::23) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|BY5PR04MB6454:EE_
X-MS-Office365-Filtering-Correlation-Id: 305c9939-b288-46c4-331e-08df50562f06
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|376014|261102123227099003|10067099003|56012099006|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261026140227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	jlvooAR27NgitoIfJnHDIP6lz0IRHnmngcWwIZ8fk1I9lwy1ea9iuTXqleic4a9qqV36vamrLCQnF46ZKKrSoJWxf+fn9lrWFXQOQh1hflrW5AEpeEv6JJ9/WhZvdiQNBsA/cwuxVooo7BPIaeI3Tm58vKp5GvKYQwXPjPYNtXyNmqDEiLpZ0wTFKkhw2deYS1C0dutq7dvcdwqhe7bOpaO48qnZMPzO6KPQBOark5mgRXBynJOe5mO+o6fa9Ms9V18zaVgAB/GHKaRdYnjp8cVBkCV/BdtBRsxMwJ2IhIIsqLL1GNzTJ9gCtrwEWwNoT7X9vSTZn5TrBRPXydck0k0p2hXurRGl1ZqW5T4btfJfynf8ZkmLBgSefy/z9ZH/16EbMC9Ej3vklmgO6pNtpO/bfgXCYGAiQjN3kj2ybJ5iviW5Z/pL4iJiQlLDHrhTaYOGzH+7yqnEYATrNSRYtX/M9f8czlrPR5omIiRUX36y/UAJfMzEfCxJ/wLQ61tQ8MZJeAebka2vEoNPSnk6N7AyTQCsBrDDaT3HdrP8cZyHMFaPAi8WQLhyIMcPdVUn5ND2Fvo2TUxC8nDfL9F6DwaUbxY7xzL9P4ZffRRhsRSHsS7mEHGWGgaOejtuLwcBQZE21jSbZPxXilNoT2HOMR0ioER0B383EkagQyFuNEk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(261102123227099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bEMwYkNqMDRyMDlsUFEvNGFSUERaL0xTQWsycUd6cEFyU1R0NXNxYjlORWFK?=
 =?utf-8?B?bUFkUTB3SEc0MGNNU2NlK2Q5KzBSOUtudUdzKzJ0cWNNM3hiZXJnMEpXcTFZ?=
 =?utf-8?B?MEdVcmV6dFNPbHVKNmpBcSsweUVIeUZweDg2MjRuZWRMUzNLYVdxNDFwZ2l1?=
 =?utf-8?B?RVRpckoyQjMraGthT1U1azRyeUpjZHNXNVBweTl6YXlWcGVpb3Q0MTVNelcz?=
 =?utf-8?B?dzdJd3FnZUFucktjK2U3ZFBkS1VCbzMvN3F5NWZHNVo2RkhGM2JMU0ZEYzRW?=
 =?utf-8?B?SjZuV3lCSWVqaFFjWGkwSGhLMVpxZXdtQUFvdC9sTnZ5OVdjNzI2OEQ4Rmdp?=
 =?utf-8?B?Wm14V1Q3QmxzWDVSTXI2MlRoNFcrbC9SRjBQZS9DS0phNTUxVWplUURBSkhO?=
 =?utf-8?B?bWxPWVdTOUZhNE41NnVyb1JpdGJVT0g4Q3FYaGhLNXR4SldsTlZiWEZPd08x?=
 =?utf-8?B?WG1RSUxNMjlnQTl5K2tpRW5VUk96Lzk2OXBNTC9NcWtNVUN1QjB0MEw1eFg3?=
 =?utf-8?B?V0Q4VGJSR1FVemF5K2RKdyswcm9KR3laNXRFUDE1TmZtc0dxRXBLcGErQUQx?=
 =?utf-8?B?T3RBMmMzRlNvK0ZjNUtNZTlRdWthTFhQNGlIYzZ1Y1h5OWhQWmZvc3BlUkt3?=
 =?utf-8?B?bzlnU1BHSG1pMmEwY3ZqakdCNXJXQ0FVRnY1ZldvL1FFTDF1c0dwWVFQQVFV?=
 =?utf-8?B?dnN0NlpTQjZ3Rm1IQ2xRdHBTWXp1dm5zWVVyU2paRXp0LzdGU0dQaW9GRWxh?=
 =?utf-8?B?K28yeldkL0VoMWNBSE9nek1aNGZtTVB5WEFBUmJoTmdNZVpacUF6bUZrUkQ2?=
 =?utf-8?B?ZGp4UlZWMW1qbGNmUlhPYnNlaTNzdE16bVhOUG5ZaTV5SENwQ2RUSUtqcHV5?=
 =?utf-8?B?TWtnVXk4VUtPWitvS1FFcHg2eFhqRWMvNnI2Yi9kSzVvNlI3Rys5eGlrUnJw?=
 =?utf-8?B?WUJnSHZZa1NMVlJuUGorK1dSWmNBZHZTRjRXVHFqa0NrV2U4N1pTMXQrdnJD?=
 =?utf-8?B?NTFaUTA3YllOeGY3dnJWcUdTZHVqTVh2Vi9oWGU4MUxEclllN05HRDlCZFR0?=
 =?utf-8?B?SzZldlRBa0tWb2RSS0x1VnJyUkxhejk3dXU1MzltT2JRaUNuZFYwVVp4QVRa?=
 =?utf-8?B?akhNQWE0ejFhQ2FqbW9JTkd3VnFWOGtxTGZ3eFNUQlA3aVJGcE9IYkFRd09V?=
 =?utf-8?B?eGhtVmpVV2dOeU81dDZXQmhZRjFiYjlMR3FvNHlGMHpnRXNKaVZoa2xjLzQv?=
 =?utf-8?B?VjRNQWRUbVhVNUdpMmk4VUxYR25uWExNVEhsZm1oTldrVkRWb25LYnhMZmY5?=
 =?utf-8?B?MUNuY2IxUE0weEZwU3d3bFk5enlSczBZbGxHWUQ4WGl0MzZuV3U5UzZJMkR1?=
 =?utf-8?B?b2JKS2pXMzZKbXI1R21HVUltQnphV3NPOTluaDExYTg4MFUzQTN6aXVrMkFa?=
 =?utf-8?B?UUJIWkpVSVNWTzQzaVhWMWNaY0MyY2x2N0JHN3p5cjJXSktjZUczMEdVWDM1?=
 =?utf-8?B?T3EzVWVYOWt5NkFsc1NYNEp2cGcwWFhOeERYVXZHeThkT0NOZ0VlbHNtMnlj?=
 =?utf-8?B?aGJwbnM5NlBoL3plNHJXdnlibjYzRnlQbzJ6U0c2eFFHS0ZNSlRqajY3N0ov?=
 =?utf-8?B?ZlVObVc5em5nOTBEZkxHY3ZjS3RKblMxSkFIZEJmV2tBQ3hNZHExTFhIYTVX?=
 =?utf-8?B?SXVtc0ZYc0lhOTlZVGtOQTV5cnA4RWlQOWZtK3V4NTZ0cThhci90cnFGbjNi?=
 =?utf-8?B?NlphR2lWT0plQVpjbVhqVkRsY294dEZINHhrcUZnRUEvR3lMRis2SmhWbmxS?=
 =?utf-8?B?dlZ0cFpUWENaNlFzeis2dXlYb1hxQWFNakQ3ZEw2U2hoSExrNlFxMU1lK0tF?=
 =?utf-8?B?Sy9pUktLNDEyS1RaanFNZTUwSjdSRnB6YjYrWWsxOTByU1VLNUZYcDBLQVda?=
 =?utf-8?B?ZnExeXl3bTE3RUxiSjdOek1ZWW1wU29GZHMrUGtkTXczYnBJQ2dIWFNQRXcw?=
 =?utf-8?B?bWNYT3pQN0xFYW1QbUwrSFlSYlJGOWUraW5yS0Z2eXgzMlE3WjhXK0RKdHc2?=
 =?utf-8?B?Z3R1WWFDeG14Z01LTFlDYUZSb3UxZlhpU1c4WXZXZGlvcHEvTEx6a1BVSW9r?=
 =?utf-8?B?VWYzUXJVcytBRjdGcEprV2xyam9WaTZ4ckNTK1ltbk82ejhYRVNYWC8rWlA3?=
 =?utf-8?B?SDRDbDdERkMxTVJJbW8rNTNFcmxwcVAva1FSMTJPVXNkNExFYmszTmo4M1Fy?=
 =?utf-8?B?K2pIcUNYb1hrRFdpUUlDa29McVBRVUdwSVRaa1JydFlydElVeXhob1dJYjFq?=
 =?utf-8?B?OXNlbkdRM0xtZW1VcnV5V2p0R2EvZVUySzVNT0tidUpvV2J5Vm5zSUJxRzNQ?=
 =?utf-8?Q?Loeqa49fM1Lm/8p0=3D?=
X-Exchange-RoutingPolicyChecked:
	Nl6mRPsflSKvCaJGFKLGz1IbeRFUGNbzUEZPl3L/UAHbln0qWlli2YsfsfYHZEegG2R7PkqH1u5kgjv7hIksffDw+9UCeSAG/kk2x1UpzY1594ZebNrcE13qBoluGV+ZvoIK/ESJUK1Gr0P/UbGHL7brfQ7xBBzPm479ZSlM7Qs7VGL/h4fEjJt8m3z7rs0g6RaS97gaGLTefTrio+FZuhgo6O1MdeGn1LUTpx/lq4CGaJvg1cwIxZwtorjQBjRPE8uEnf5MBrshR433SlAbW9RGtmbGk+GLpDsO/Mq4qBEOQrMyIHtg5gQJlqbl8Vql/Xap8LmQI4LWVVMf2bBq0A==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	zVnf8tOegWvAeNy0TcNLwtJz4Z6W/KaHDB7OYWEJdlEDTnwI+WvBCBiTtxLvRteU9ruAP7wlsRG/4/e7AchpKQ5kIz3hSbSzCm4NFl6saYmrZXC85Cqpo1+bE2v4ofBfimN+H1UC3Vf5x86EAOTDmym7+x8/AubTp56xQLocYZOHy2jPnXL6v7SmLLCAYJVFxvQLt6v2beBuLCywJUhJkHEhYK+IWrKioQGxTZMXc104MSKu6p4QKT9/nYbreaS00HZ+lxmznutmQ3foe/cwm5qSOhbZOIJteZgDZS0r7k+OnvxKLlei2WJQE+qFRXyYypSkThmaUKwvuX4iddagc7p/UkONCAQqi66YxzJYQq1qgMZK+kqLsQELFJe5w8wUe9v6OG3xwej2ThF5TcGD2JHgVoMtix5RxXOslG/5lukQqjtpuWcFRlSHG3ChXugr/rAgS4+wkXelR2DSFxVLmUL7AVWva8h6q/tJXH8QVDM48CjLFxt5tIQl5aNzXxFoGZdNUnpdxlfqZfqfwkGgdbGWACuGq0RO7EKKsRX/UziYPUSt05bzm1tMdatE/7Tu1BqIBT1Sa+dQD+KcoWG5gudJImmSiC4+jeZKGWGE7X+p7i9+PfVkUE9hB4eQt5Aw
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 305c9939-b288-46c4-331e-08df50562f06
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:25:19.7245
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OsVi1maw/DoWimQrH0AsR0IG8WCkmplbYdReUPYR9cJ9TT8IV9CSNiYJdmFfjU/82Mb03HtLbu3ZMNqG2AcBtP75RtghQFqs7Y5Bk3WnIdU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR04MB6454

On 25.11.26 11:21, Dongjiang Zhu wrote:
> -void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info)
> +int btrfs_restore_active_nondata_bgs(struct btrfs_fs_info *fs_info)
>   {
>   	struct btrfs_fs_devices *fs_devices = fs_info->fs_devices;
>   	struct btrfs_block_group *block_group;
> +	struct btrfs_block_group *active_meta_bg = NULL;
> +	struct btrfs_block_group *active_system_bg = NULL;
>   	struct btrfs_device *device;
> +	u64 active_meta_avail = 0;
> +	u64 active_system_avail = 0;
>   	/* Reserve zones for normal SINGLE metadata and tree-log block group. */
>   	unsigned int metadata_reserve = 2;
>   	/* Reserve a zone for SINGLE system block group. */
>   	unsigned int system_reserve = 1;
>   
>   	if (!test_bit(BTRFS_FS_ACTIVE_ZONE_TRACKING, &fs_info->flags))
> -		return;
> +		return 0;
>   
>   	/*
>   	 * This function is called from the mount context. So, there is no
> @@ -3165,14 +3225,38 @@ void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info)
>   	}
>   	mutex_unlock(&fs_devices->device_list_mutex);
>   
> -	/* Release reservation for currently active block groups. */
> +	/*
> +	 * Account all active non-data block groups before selecting one for each role.
> +	 * Finishing the extra block groups releases their reservations again.
> +	 */
>   	spin_lock(&fs_info->zone_active_bgs_lock);
>   	list_for_each_entry(block_group, &fs_info->zone_active_bgs, active_bg_list) {
>   		struct btrfs_chunk_map *map = block_group->physical_map;
> +		struct btrfs_block_group **active_bg;
> +		u64 *active_avail;
> +		u64 avail;
>   
> -		if (!(block_group->flags &
> -		      (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM)))
> +		if (block_group->flags & BTRFS_BLOCK_GROUP_METADATA) {
> +			active_bg = &active_meta_bg;
> +			active_avail = &active_meta_avail;
> +		} else if (block_group->flags & BTRFS_BLOCK_GROUP_SYSTEM) {
> +			active_bg = &active_system_bg;
> +			active_avail = &active_system_avail;
> +		} else {
>   			continue;
> +		}
> +
> +		spin_lock(&block_group->lock);
> +		avail = block_group->zone_capacity - block_group->alloc_offset;
> +		spin_unlock(&block_group->lock);
> +
> +		if (!*active_bg || avail > *active_avail) {
> +			if (*active_bg)
> +				btrfs_put_block_group(*active_bg);
> +			*active_bg = block_group;
> +			*active_avail = avail;
> +			btrfs_get_block_group(*active_bg);
> +		}
>   
>   		for (int i = 0; i < map->num_stripes; i++) {
>   			struct btrfs_device *device = map->stripes[i].dev;
> @@ -3192,7 +3276,11 @@ void btrfs_check_active_zone_reservation(struct btrfs_fs_info *fs_info)
>   			zinfo->reserved_active_zones--;
>   		}
>   	}
> +	fs_info->active_meta_bg = active_meta_bg;
> +	fs_info->active_system_bg = active_system_bg;
>   	spin_unlock(&fs_info->zone_active_bgs_lock);

Sorry for hopping in again, but can this be reached with a read only mount?

> +
> +	return finish_extra_active_nondata_bgs(fs_info);
>   }
