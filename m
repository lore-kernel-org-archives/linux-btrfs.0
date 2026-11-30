Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036201;
	b=IaWK3zR+bprmXAIyCdHlB0FumJvFhzGUOWNNakX1CZ92hc9E6Z0MssE5bJTHk6XYYmXT
	 1fknHLBP2bSUcy6y63j1eNuof9ZronKD0XuRE4nkziPvCLxKmG6b0ZmaLq5MbPVe3jwSn
	 q80daO6aRg9BK7rhSh2DTFeXshCxFFmX3tdx4kgLs5iTDkebt6iDMqPI7EZO83mwgOxXS
	 dTRJK1j4sUz+V5H/3CmbEDEIx12J+0Kus427AnvYFlwiTTd6mK5Yx+q79sJmPi54At3ls
	 Lkqgk/ZliMZZaoY38Ex8nwuII42ygqgLTu0HP8irY+i3d7Vx+sxyXs/s3nULjCwjaeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036201;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=7f9nZw5NF4OFic2GfptaYuHggB58qC1DYcTCHINRF44=;
	b=tHiToE1RclYzZYzFzWDrS1gPKQuUF9dQa7oCdAkLjVRtJzdQ4AJRrSyxAYsSoIaYZblj
	 1ICkGw97XLk1nPPb1b9bj+mVNDaq4t7iNcx552Zo47elu6crLbFZmLGH6z77wM9hzoxbS
	 OIF2JCt616iy7tEIKMjzpPk5e/rnsu1RBjp9aJTerzaUNjux0Od/c54W5FpaOmK41wOCG
	 4LkSbaEtYqlr77KXV9fplqVNuH5vM06SRrgMs2d7Bj7PogTfxf8cpL0CtDrgaDIl/W3NE
	 cSUgCSGy8hhtp29/qMU+SclgTB3A13SLXqcRiNNywOp6iIubcgpm4HZUBU4/lOdNlWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=dE1bMGp1;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=nZT4qXot;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92B6606A31C
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 10:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C92B6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=dE1bMGp1;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=nZT4qXot
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796036200; x=1827572200;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=RVT7pr73NreWs2FqQTRN21xrWkzqztK8MuVDe43/uto=;
  b=dE1bMGp1xKZi9bx0XRX5yNCLD7uFY5LEcUTDe9moeSyst7z3fdoneBnB
   pti863kYYZ3tWyvsLpCpmIMLxsWGCewP6lD4zeNQqsKk9teb4fcrZTWDU
   2FZ1RAGouiFwNcXLfp3JuwO9Lk3ZjUOaNhmAwNixfiqCSnix0DgT/xszC
   IstI0ILIh+zUcmlXHxXOxFN+q5GGGyJc5ZXtJ/Lt5gbnvp/AzSEYTOJ+g
   uqWuk7cScafZhVHqY+Tgbkt8BplJYYtLc1K+6W1KDAbphJrRJhNy+IC2N
   E1MLTjBQC9LB9EPgawWm7mvoyMHklO426YaGvrKA9A///TsFfw5Eb0c+X
   A==;
X-CSE-ConnectionGUID: CvM6sKc4Sq+TmmLZaRaVIQ==
X-CSE-MsgGUID: Cr91wrBQTESArjbB2AX4eA==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="157848793"
Received: from mail-westcentralusazon11010012.outbound.protection.outlook.com (HELO CY7PR03CU001.outbound.protection.outlook.com) ([40.93.198.12])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 18:56:40 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DMiqCYX5qMvLNbrzvQvwNwkjIRDyPBcOxMEPezQ33Opw1ovDjCO3qt735EZV+XqgmwUlS6Y9qtsD0m6bTt6Bb6709J5Nh1c9loibYhmLNehx0YBtsIMXHcsCfs9hhwI8PLjxdOt5GCp3+KYV4osVfWqbS2ckIQG+esj1d4rVcyP88bm38MdPxkH7qgcwE+/1P3EeeVWWSs6Koyel7s+fcpRJmsATiqllci7KeFOW/9lx/ctw6LasAFN5du5mjESERbL7VlWWJEBg8gcysqH9II2e2n5D2BEMTxRx3/zZmS9B46vvvVXSC9c3VYC+49Ad9kaarmvbSB1C2s43N+Rx8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7f9nZw5NF4OFic2GfptaYuHggB58qC1DYcTCHINRF44=;
 b=fOCE/N6B6Y48EyMwHSXAfrUGiVpH5pNMO7QIo/31KoTtaz2UjE5kF/dFttOCXXnNwZKcQuDQsNRec9sf9XjE7JW7NzkUAdzGX4e2FZW54pmrfXVeNUN+n1aHM0b1zg2yYrELTwvN4D9r/bOVOUSHmCxBx2XhQzX4Unl8SdnFyfCs1fRqNRgM1phk89lviig0PJ889iXU2cu2V/TBq3syBzbeHKjquOQ9cxsjdNI+pinlJ3qIbaO70+D8FCwYqnynsLw8hSuwCU8YGGaG2uCjsLSln0XVxFdMYzkLZzcYnb+RZogu1nSdoHrpxHVxTZhziaC0BZPkpKtdXkoGAbqsIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7f9nZw5NF4OFic2GfptaYuHggB58qC1DYcTCHINRF44=;
 b=nZT4qXoty2zW2DYY/Wfr71k2rsw1dR42+8LyDKM6dmBVRllEWpwaFQgvNla+NW/1sGptXQsUB7bJ//ggw3f7nEiZejIjuByhA5xpL+35lXXvYwdL1OL4FuRkIUrI0yLOOhEZIiKbiqKX+Qbcz74b24U4aVh/Y/ieGpWGVI8/iRI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by IA6PR04MB820133.namprd04.prod.outlook.com (2603:10b6:208:5eb::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:56:38 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:56:38 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Dongjiang Zhu <zhudongjiang@fygo.io>,
	Mark Korenberg <socketpair@gmail.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v3 3/4] btrfs-progs: zoned: add btrfs_get_max_active_zones()
Date: Mon, 30 Nov 2026 11:56:16 +0100
Message-ID: <20261130105617.1297578-4-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130105617.1297578-1-johannes.thumshirn@wdc.com>
References: <20261130105617.1297578-1-johannes.thumshirn@wdc.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0360.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f4::13) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|IA6PR04MB820133:EE_
X-MS-Office365-Filtering-Correlation-Id: 12cd0021-83fe-4c96-4732-08df4ed09bb6
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|376014|1800799024|10070799003|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
 DZmB+YqT74yWyKfawz/gj5Har77msEkC1rEfDQPZOgejd53XKmfGLqICWWLgESX/gDwNsW4hq+rqmuPFuuZHJJfJdd1Wqn2ICYWs0mavV4q400+U2oC32BSpg3DRTvWqkCpYNvBWVCARdUn82VdBtRxqu+XSj0yP9IhHDmPE7lfRK49DTqrnh3ukbaaYc7B78vEtW1LcztuYTJj6HQtGMQtAQOi0YyJP+6IfDCTDh7dEAFsBImlqEF4R0Lbkv3jhmYtXk2bWll2jrdvkJW3VK2GNL4wcLwru4yJ5Uk/AnPIwFAqwa1S/zU1H9Bf5D8g9R21yusqGMicYuEvYQkXYbBbbv3LwIp2tF1QZWwqzl3ePph5DyOJDr2wLoTwsFkXn2K2sfOL/Q+lL1/of5CiJziC7JCj0wRZfWTacqSJo4P30CUIK86MDAAbwRf7g9dFPrMxEdZk7FZ+7QpwxugvGhAeaqH10vLVb58sjYPjcraxJksWTIBCxjo+wzM+YJwwBdh45Hjw6Nem8bqRWLEb5qoGVTljKPy4xD0PO6YpCMLEQN7bhA3P1hzec1zzR1fKUzabK9Z9ez+HH0i8XNQz1VIG+hYdkmMPlVPDTSyazJ+OsfuVkV5Zt/gBA/1Pm4lHX7xSLamaf5t2fbyl9r0p4bfLj/cg5aI3HhyS4c/WoIxA=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(10070799003)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?dRfGFMHk3i+sudLgnF9PdrB4d+lPTlGuzDbZEyAd5OpBPJ//HVQbHq+3czRo?=
 =?us-ascii?Q?f1rAmX9+2iTl4CJ6RcVbTRkJSM6w/V3szuN/GFRwBm7TPbqRsBZOAczyfu6J?=
 =?us-ascii?Q?6cjoP2Erd0DrtAKdFgVbKEBjbRy0caRL/hPlZ13sD5siWc54AOUYBkXir3xx?=
 =?us-ascii?Q?1dGzcl3MYJyZzyHBQ4cayhfNgGTQ+BwdN5OpxyHGKpPgZ0Twh/SCBBTmkcua?=
 =?us-ascii?Q?XafXBwC3MHfkeYJGRcr//KUdtlpZSCMhFEoSxqcsLh/qWfrLc9zOD6HqxXI1?=
 =?us-ascii?Q?r3ucelKvmmkvvlfYnGt/hMS8so2Rhn15DDD62E2IIfkEzJ9unleY22T9i5Ih?=
 =?us-ascii?Q?C5u2czot57JVekR+5ZNSdZgC1VrAkcfDE8nsBtL2AcPrmIk4eWcoLP26Dmmm?=
 =?us-ascii?Q?mRYf5VuYpN5VehG6tDkFJe/04f61K37vhW66K1z/1e9lqZFmtIQO50WozR9X?=
 =?us-ascii?Q?dvsfBDOq/wOl42g34cK9BSR+N/tentnMM51SFeNHtp4WWh30ddf7za/LMSxu?=
 =?us-ascii?Q?AyAB/aSPq2lXbIwSqpKTeWMlhQ3WRarCUIokc/ZXh1gOuWfkmaOuNAiGglZq?=
 =?us-ascii?Q?lrPwWjr0bPQCRqIf5zp5eXYvccDPMvsOirhvTA0CzzCJTbTXi7uggs5dm0yH?=
 =?us-ascii?Q?0aEhdqruL89/1c3X6clT8cLu8a9vekON5ERi2nY1gWS8aPYWUMYEp4EcXP5V?=
 =?us-ascii?Q?kHnsDD/Ew2Fe/65FT1qHm1WENQdwkMs7VeZVsAzUgNGeMeLjGZDB1N8O8Vf7?=
 =?us-ascii?Q?ycUPNaH+5RoP+Jrfrt9Ap0A0KEAIkXTp8v5ZOXJdE+ggEKJ+Wk3ZYYT/c0eJ?=
 =?us-ascii?Q?GWW6OB5hL6FAfeLxaJK5hrVUrsw5MRagkr0kH2+WX7H38/If7ABdmpKz6LnI?=
 =?us-ascii?Q?o3ZbFJNTWFw7zaPSE+HgDTLI/Cq34VrkaMUb+3cXbwZCAj44GOEKyk/vQWtT?=
 =?us-ascii?Q?H2qja47zD/EOkB4RXMgDmGfCOe3PFtGzvVMGHONmdUAyqjZ9x74dsrab/twW?=
 =?us-ascii?Q?EKoMgt+rkeVdQdEgI3CSK3lGNGEp9M+QByp/CEVXO7fx1anhaFuX0y6fNdkc?=
 =?us-ascii?Q?sJenxl9Miht24M/niX9HzB1M87ujg0jZ872FnUQP0uUqytcPFNW4TwaXvgkd?=
 =?us-ascii?Q?bAltlEqq5ndU7wXW4kNaqe3zIG8zXmhwiSygdkgJdv4iXRSva3f7HtEVYXVQ?=
 =?us-ascii?Q?+/6g6h6F/lXE7S47lgZPtEhAurWAnjR2dQJ/l3NCb9+ICiYbtnYHTUYsn7KG?=
 =?us-ascii?Q?9K2yqPRPihmIbS/Pj5lorauBMwSA7q4ipYo8aCH5kcNDIAftUy88Sj9hXVGQ?=
 =?us-ascii?Q?m2DHoowcfg9WoWD9gSsUjPsywZ0BqEErkWSdqcDWrm2lEMMkOGodKKWptfdI?=
 =?us-ascii?Q?6l6ICL7Wu9Xu08ZjS0mmi538yUXoP5kHJ1nmGt1zqPdUXYvvxgphCCpAa6Rv?=
 =?us-ascii?Q?6g8ZeAjKZ105nknAmDw/LjJBpocnW2WYcsghUdHjrwWI+lUQcvz0brQc4X4S?=
 =?us-ascii?Q?7o+q3c0PD4NFb6EOLrKimtTGF2KwYEPJfwIFFjfE41nqEAA10q/moYAEkwEc?=
 =?us-ascii?Q?YLL4A4EGcqrdPwakVdkOgDUCoIW6lXX2C4N5VTcMRz9FmhfsLxymqPV3Mvq+?=
 =?us-ascii?Q?a0sVt2jnwfpzRi9tOYs3fCp+Nhwg4nX3EEZcltz94KiinS9POw5RCcMI12qo?=
 =?us-ascii?Q?KrENB9GofK2J0sLw8LxYsK/2WcCCkvKSZKaVnq7WdCSKNVt5YSE2UiuAMzif?=
 =?us-ascii?Q?7ykdl2xpfT/70PSHL4R34EWAaoHDejrRgkQjsGnDZrpb4hyxX2W9ifeyw6eO?=
X-MS-Exchange-AntiSpam-MessageData-1: 69yRYR2V39qw9EwekAV/iGsamfUltdyUh68=
X-Exchange-RoutingPolicyChecked:
	O2rV65ChKWEjbVbAj65yNwjQdds8zY+w4+D8rhTGsafxliDPCRQPZctCE4vg3Nwuq3uypOS9OYC+p7+UO1z2Uy48SL2TpRTiONGA8jyDeqgM+O8X+CH+xdQ19+iFg5ruHz2n6NHAuzg8vZXuDFcZclGBb8tLBbX/sfLIaUBbXDvTzK4m/i3teCDMxwyGz77ltP1xFwAHtZkk7u4YAvDN6zQXC5wu7YoWfL2Qrhur5mTh1xi5ya8lEVWkX/eaFi2oN+CppCJIOpGSfu8+jrS243Tle3yMORlerw4OKKMUc57Ef7/5Z0xz0ClwVCLqazdPwGC3TioFYVfTzgvMWqgjGw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	c+mFs9eQKIhLK3PpOlZVZWOXMAWUY9DYyryYCiwk0fUSiKNNDRZ7UE1Mt/HGbDzuikEqk5qc55mGbKF1RP1I1mETmpiJBt7HFnrWG6Zo9k7KyL7SPV3DAnA3fqrWBEauUWlvrJKQen0Pg/ukLmir1vael2RKXfLnE1aam7ob2Gx8pSAThc302IgZ2ob+GJnguNNucnmVsTJtvROsA7zlz+A30MBc+6mSaAD2VGmysaGAXL+0V5Wahzb0tUiQr3aWvTOH+Pm4mcikdsqu1R69gxt5O+XwqwwiGrp7hiQ1MbnkTcmOnqUi8OQAIFRu7wuik8YDC0BpVsg2gvN8cJwCV77JfYGqNHQ/etVfrvDiDhLgItYshHw7GCKZ+hh+aBna2th2EWHnIb6aSTBeJBFeS43hRSupVqya7htWHCdwJPqEBsrswq0TCm+4nRuJcVJ058qNtl4ktqy5KFg1TUJZMyVgtlmC6yKjVDbk8FkKHzumB7Wf4llE+KXxOYbfC+Or+VIOPFXM6H66fWcn2Lv9GvgYhsEuiDt9ATMO+s/3fAsDKf3uanQsjl+j2yoKbTgXigQm44NxjrGqHDDVoe3B+mSOVFWASlhF4ZLCFo0lwfof4DwSY8+qHRJxqFoXfVhz
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12cd0021-83fe-4c96-4732-08df4ed09bb6
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:56:38.3889
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /YO7//hAplkJHu1xsm1krvV0hO97rgL7Iv3EAQvfM0XVqS8aSSn6K9a5MrsMEN9D+95sj2p55TBXNw98wkzpSrRANxRh2LBwaUVjSBEMbCQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR04MB820133

Return the active zone limit the kernel uses for a device, the same as
btrfs_get_max_active_zones() there: the smaller non-zero of
max_active_zones and max_open_zones, a default otherwise, at least
BTRFS_MIN_ACTIVE_ZONES.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 kernel-shared/zoned.c | 25 +++++++++++++++++++++++++
 kernel-shared/zoned.h |  1 +
 2 files changed, 26 insertions(+)

diff --git a/kernel-shared/zoned.c b/kernel-shared/zoned.c
index 48313ccc..d66cd2b8 100644
--- a/kernel-shared/zoned.c
+++ b/kernel-shared/zoned.c
@@ -67,6 +67,7 @@ static u64 emulated_zone_size = DEFAULT_EMULATED_ZONE_SIZE;
  * - 1 zone for relocation
  */
 #define BTRFS_MIN_ACTIVE_ZONES		(BTRFS_SUPER_MIRROR_MAX + 5)
+#define BTRFS_DEFAULT_MAX_ACTIVE_ZONES	128
 
 static int btrfs_get_dev_zone_info(struct btrfs_device *device);
 
@@ -155,6 +156,30 @@ static unsigned int max_active_zone_count(const char *file)
 	return strtoul((const char *)buf, NULL, 10);
 }
 
+/*
+ * Same limit as btrfs_get_max_active_zones() in the kernel. Unlike the kernel
+ * this returns it instead of setting zone_info->max_active_zones, which stays
+ * the device's max_active_zones in progs.
+ */
+unsigned int btrfs_get_max_active_zones(struct btrfs_device *device)
+{
+	unsigned int max_active_zones = max_active_zone_count(device->name);
+	unsigned int max_open_zones = 0;
+	char buf[32];
+
+	if (device_get_queue_param(device->name, "max_open_zones", buf, sizeof(buf)) > 0)
+		max_open_zones = strtoul(buf, NULL, 10);
+	if (!max_active_zones || (max_open_zones && max_open_zones < max_active_zones))
+		max_active_zones = max_open_zones;
+	if (!max_active_zones)
+		max_active_zones = min_t(u32, device->zone_info->nr_zones / 4,
+					 BTRFS_DEFAULT_MAX_ACTIVE_ZONES);
+	if (max_active_zones)
+		return max_active_zones;
+
+	return BTRFS_MIN_ACTIVE_ZONES;
+}
+
 #ifdef BTRFS_ZONED
 /*
  * Emulate blkdev_report_zones() for a non-zoned device. It slices up the block
diff --git a/kernel-shared/zoned.h b/kernel-shared/zoned.h
index 363ef4a7..e323baf1 100644
--- a/kernel-shared/zoned.h
+++ b/kernel-shared/zoned.h
@@ -99,6 +99,7 @@ static inline void btrfs_free_zoned_device_info(struct btrfs_zoned_device_info *
 }
 
 int btrfs_get_dev_zone_info_all_devices(struct btrfs_fs_info *fs_info);
+unsigned int btrfs_get_max_active_zones(struct btrfs_device *device);
 int btrfs_check_zoned_mode(struct btrfs_fs_info *fs_info);
 
 #ifdef BTRFS_ZONED
-- 
2.56.1

