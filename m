Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817420;
	b=Y5SsJVk7WymhJpsr7+uAIG4IKNz62lvS2HLj9wdy2rMrZgfxqGvToh/fJEEG57LQJVMa
	 RpYRQppoEnrYgrobE+3Byn7oRFDN16KriCC5+SCKkzUnUt2bbisX4m60hw7S2RRwJfkJi
	 KrmlKax03edOElG7ee1sif0sqyww/m8Y3iIiXyAnayguRw5U2Hx3N1G3zYRqmPM7vY+Ll
	 F0Ey4vimsN4+YpgJOkFuSKVYPoQrDzaZCYXZsX20HMwB7zLvD3hR8KWFVQ4E1pKOVK4Z9
	 YDemI3r4y0mo4lZDveQKNIqoC1fqegUt9HWpXbTswcr7EuZgNXKZnjJUb3gop73O3LQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817420;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=n5H2faTrFxweUZk0ACOaCRKph+OtJPeLJSE1FY5dUfo=;
	b=Jzwlo5h1t7dFYJrx2nLbsC2ZIE0sW+QfcrpNFKujSqrCXJee/olVvo8uW8dAE40MdeQS
	 RfzAF32qOTQwDLAKDXhyZRtwAnHqr4r/mHchsrV+yyZO9R9TgizIMGtlK6E+TwKGJE/4d
	 9jLXUmGPosatCCaw1kWLgA/QZCpNjE0FcpoInD4XpmWcfVn7MpD9ZOMhtu7D5+C2xLObZ
	 g4Y6eaYgZlyIgZ5/Pst3PMFC2g98LVY2A9zjmppreF3nsWNmUZDPxyFlCg2404+dWP8nv
	 xsgkLsUNxQ7JFeoZ90H7nfICvFmopQYEKMlFUJ17XfFNjXXp1NwEhBj77ab1uAQdKNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=M4pVEHau;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=DeKA334c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.143.124
Received: from esa2.hgst.iphmx.com (esa2.hgst.iphmx.com [68.232.143.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952E9606A31D;
	Wed,  9 Dec 2026 11:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 952E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=M4pVEHau;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=DeKA334c
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796817419; x=1828353419;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=XHYDacMurp2geKE+xqbOyvDj/QpgHTBeoZSPttZkwsw=;
  b=M4pVEHauGGV0OzhawXxpH55w6VIszgSAx3S0VBkBtrV+8c1g1oZlhFmd
   /uGZTWq0V3OtwGaNp3MZfP6vzcPxYphwlrZOx95PgNEAHFIIH81vZrJgI
   7Bu8hBFon/1y/wYDpUsT1guIrmfOQDwaLy1Xfw+cfcVOMFYyLE2eGwiaI
   dps9l3vhxWWuoeSswlwgPdpFnwFsz4S/xlY9HrqjZ7PG09q0k7S3QB1FV
   p5p/YP5k+mE1e9D+i3x271UtGHcuTN5YXeQAY/X0DSPgr0cx+yJ5FyUxc
   n0syJ8uGwuZrCCUNxy37NgueQftHqfbspBgQUDtPVJvQ2WPzliEMUVU4V
   g==;
X-CSE-ConnectionGUID: 9N09CTWCSqCY5FedP4xLyA==
X-CSE-MsgGUID: VfZyU6lmQ8eIGXqjhOlpXg==
X-IronPort-AV: E=Sophos;i="6.29,87,1794844800"; 
   d="scan'208";a="163870660"
Received: from mail-northcentralusazon11013052.outbound.protection.outlook.com (HELO CH4PR04CU002.outbound.protection.outlook.com) ([40.107.201.52])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 09 Dec 2026 19:56:52 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v9u/B7n9bZ1DiJiwi302MHWQxYbacc0bffklRPpHz+NNwTLoLzcfl97aLIHjE1lcvuNSWD9hUZ2yQO2lKne4ksqewYJPzd4YHU0e1qrcTt4Er0v4Lf9Bi9shjN4lhxeX0rYADSID4Xs8sQgUSGkpqKZZkJdED7Vuipj6gUX0ah1G4eiFkjCbvD4SGFxNi88jPzB/Z7x0xYpHT87iqcidqECRtEr8rtqsQEV/Z+OQ8Q+yyk1eXHGraWBNQds+/ali8yZYAK29zxpFLFznuKcx2wN4rb5+/lvxN6fhnU30iygOFs+lLd8CcPM4N4/5T1VS6a8sPOQDKTVZgCI8UWFBkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n5H2faTrFxweUZk0ACOaCRKph+OtJPeLJSE1FY5dUfo=;
 b=Q9jEHWkHiEfg4o8dA42bVUFplPnfeks2wILLemw8HMNCdKwhk6aNRLEpzRpgEIDtOeJ1de971Ozj4Z+dXYpPFOORK0gG+oOEvPKQbNTx0o57FN9W6yhhAT5uDVn7vPDYGniHIew9Fie/p/k4pCVzJvltOzMAPrrwcKlQK1IE/smJCgaVhDLRqY83wddshpbjTUuQ4MKssWkdwMLfmdZ+Hp0mTsjq18UO9AgYT/DVVrYxU0KGzFJPqIE1FEpsYbBzUHvVhR9dXYElBeG1yS0KNR96UzXfYhEE55AHYm80d3A6QCs+graPAJxY7AKgbPNGzkLyEmT74HFzpSzBrjVTGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n5H2faTrFxweUZk0ACOaCRKph+OtJPeLJSE1FY5dUfo=;
 b=DeKA334c9SdRNC4ubC3JBnHqN7nsTtqZ/WnwOceiVbqiq3qZPqsQIAg6qefOv6XLhHaJrMmOLLUXvBMx18s2FQafZvkP6TmetSZPoJ7PmAtSTncPzJL/OI3xc9XY4EaIYc+apuep6Qy5KAgOlLSAOjUikRigPNOFYGy7VGDbyh4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by CY5PR04MB994689.namprd04.prod.outlook.com (2603:10b6:930:129::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 11:56:51 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 11:56:50 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: Zorro Lang <zlang@kernel.org>
Cc: Filipe Manana <fdmanana@suse.com>,
	linux-btrfs@vger.kernel.org,
	fstests@vger.kernel.org,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH] btrfs/364: skip on zoned devices
Date: Wed,  9 Dec 2026 12:56:28 +0100
Message-ID: <20261209115628.3153472-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0117.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::7) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|CY5PR04MB994689:EE_
X-MS-Office365-Filtering-Correlation-Id: 74e1677f-8859-491d-2eb2-08df55eb8294
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|19092799006|23010399003|10070799003|56012099006|261026121527099003|261009223027099003|10067099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003|261028144727099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	+GkoYWNKo0St8YFY+hy3krUOk+21u6UGm8oQpZoGIs3zo5ZZKolghdx/6g67nVVQpPFwgSh2yyQaxC0FfNmuf6cLPNxbEIpuRh1KBncKkJIvZWGmY+9txqdolvqd30EpaBHVfL8rin9jkCklEh4Gs4lifQrpqY5pWgWxws7QhzLQf5QxLHjkx8izbODKCaC8TQcRqDAFIzCBUDbjB99zf2DfuuSz1aunbCX9MJev8doa5km8X/g4lhWT+BaBPNZwxsHyJ+Pj0jNuQ97PwCaTWJGZ91QieFLXsTyOtv/xjlk3Hj6WyOpXyAAhz5h9i7IitQNcw7IzaraOFL0AiZ7VA2CgeEl/c8ErKs4sPQlgDX/scUQ9C7FqqWbJIIWoVXsP6XD+l3Y4mzUjcJPTfhVLn7cMv3L4X3I3cmLmbx5D6W0sVIJx1AuZOfPCQM6zK9K0JxQhqDuHRwSqdjtHL8Jd2a/p2t8a7N3T2XVVH7IQRUIhU4WFfvM6zGyroWDeaDkZW9OBIxXHJUZ5KALxhNxOsvDCFAYAcuT1PUV2jeVsY6u7X+BNS3xay1b11BtslGLf/28nCkdKdcaLh0VvEOC7+VMPGe34MucjVgB6Qr6daAtarm2odD6OYdlbNxIpyIiI306WVSNdMDBuAONw/dTRT3WhPIwqTWj2pwvHbhcg7c8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(19092799006)(23010399003)(10070799003)(56012099006)(261026121527099003)(261009223027099003)(10067099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Aq2LCCKQNB0R3vcmOEg8f8LpYJJeax6TlI4y5fOVBT+jBVdZsGfgXihU6JWi?=
 =?us-ascii?Q?pcBOF9/qq0suXnPzVwDCX5On9sMt4aVCj/B9E8kqG5eqrcsfGEexq73z5OLS?=
 =?us-ascii?Q?yrmPyxKUfuGM4Li434M/XYbOEXY8tusbm9DbGpB1gmrEINw4iTUkqYgKIcba?=
 =?us-ascii?Q?KnENybr+VDVXcbObeS5hmJBYnl6DIS1gWzIbg+T1ixqjAueiuSkB6+7SkGw0?=
 =?us-ascii?Q?vgLB/UunWaIGDBEH5veJscFHXL66dF8b/N1+QDXg8ltMQFLLLayDuyh6n5oS?=
 =?us-ascii?Q?Lz6SxfSbi/lprLjp0a77HKYw24L+e/HQC6uns6l/oY6JkILgEZtX9nEM7okS?=
 =?us-ascii?Q?+6Ja53RIN3FwddAfOyt7VTyDESJ0mYlNbsWljAaY6fkw0QL2kgyS8FPPrcbP?=
 =?us-ascii?Q?FIdgefQSmDeKyizxCHrV2HBB5bepjaU1qaxvU1xnbvO8k9pmW1eVfxvOJ5WY?=
 =?us-ascii?Q?rMddIdYDm779g5035TOQ3bEC+ti5bsd9u96OLZ80/2QeH8tdG0CMkegyyVVf?=
 =?us-ascii?Q?TV/Vjgi/DtAa6GrFtbE/oCe2wdjFxz0r+pYFm8UP1CDTdQHDAl0RrOoAv/BY?=
 =?us-ascii?Q?Q+89+jorkZRLIaombnveCQvVLuzSgXBlzyUE8m0n2snKBCSalykGgDyVfUCa?=
 =?us-ascii?Q?SIgQCfWUAQ58bGKCO//0FSfpLbbZ4mSN/hujX7uThTqtk7A+A7T4fzdDqf7q?=
 =?us-ascii?Q?IRev4vG7SHEo3MF+10QUZG9gFlpSUh10X3eN7npVQcq6DEaEVAQBeTXxlPUu?=
 =?us-ascii?Q?jahlV3P3vfd4lLja1fGtInA529zRhBMg2slkzrHrAm1mRuJB5mJaCwPkbdbv?=
 =?us-ascii?Q?ESPrA2PUaxdSZYWU+R0IBGqKAfhd+eofI5tGmYJk/ji0hQiWM25y+2hbCs2h?=
 =?us-ascii?Q?9/I6PsGJ+NvPz6jME+QEo249Y7KXUUnTBFmRCZ7KPVADb0iKQSOLW7LCLMzg?=
 =?us-ascii?Q?cPouZ3mCXQYst/cwB+vCTJuL8+pfPPt674AgmXBXXedloAcxGGVER/DI5ir/?=
 =?us-ascii?Q?sbmXiDble5skigxlQoIoFuUTvzBNZ1ICc0iJC+jEa24FwXV2skBC2EfUHVsV?=
 =?us-ascii?Q?0H3p7IIx6EiOLgAvEsH0HvBtc5AZKSdm27dBFdVXMbJ06TJF1fclBKQcpmDs?=
 =?us-ascii?Q?lsvlexrzRhO4p8j2VxsU50tbaF/03txjFHOgxx5GAHO3yO6qdNKRMZ9Co63e?=
 =?us-ascii?Q?EeRbjnOe4w5FGMUiVarfoQGxzPzlTHOM4XWgEr8g1nKceYopfR5HHchkjWGu?=
 =?us-ascii?Q?2gWBbdvxoWVoQjg+SYG95h8QhNb9JNzx7ARf/gop+A6tg10NM3dr97ygWoAr?=
 =?us-ascii?Q?yswKxQh427Rw+wgsU/I0NvVQ28b4phFVAyzGR0NEH3cGLHgW4yNo38rN/6Q6?=
 =?us-ascii?Q?URYdmjrZ1+90RySPuNhczGyVNVMjFIX4xukmPRyJwv6AlH+ZEx+CDJERzCaJ?=
 =?us-ascii?Q?zyCZ/88IULKI3o/jrLkydwn1WngQxhoFdQ4pQdaXvm5j6Wsd0Y93KI6ZB/vC?=
 =?us-ascii?Q?C1PptpPCEMu4qqVotXR6qHkrmXjGl/Gky8Iy+1ub3kRE3XhACucXnkwvT+eu?=
 =?us-ascii?Q?uS31ymXG90l5/TqqF6EIemm0VWF4JOjs8WCL7NDiwajbeEUmxXAD2zI8ZtM/?=
 =?us-ascii?Q?k9Iyzl9wEYwjycLefTMXh+/XZZfFp7ayuHNR5bhLp9Dw1KVgxgLitYYXH6Ci?=
 =?us-ascii?Q?eUbRY0MwksaOTbrxTAjaUonRww2UNxYf7tO5YxMp3K67mBzlXaHt6sIJ+2Lt?=
 =?us-ascii?Q?zGLSnVZPhpmdpg3woDrm0vTDkK/PFcagoYllxKHiMGjdNU36FeMJQHgb14/A?=
X-MS-Exchange-AntiSpam-MessageData-1: G+ObJVu8KEc9x2HKs6RzikD7s4mcMbTXJ9w=
X-Exchange-RoutingPolicyChecked:
	ozJkQEs4HJ5oGGRFdDgymq4IHatzMPcpklzxRQj3v7acLiZy/1QZR3TLfq9jQ1oc76U483hpuour5ZzwlW9PzdMWY6PnAquY3vtavf9i2hi3bHphnWBMU1NUfmI6eF1w/9cqLR7XSJCE1hzKVsV9GNVB/qIoz5/iQBpj40UGgJDOUKWNzeygK1Q9WgMjPOl0hl8AU0Nf3GEUn4kR3PcST+Fs2Gdbg+yctebGdTW6nKL61O6VshpcStAbksrrpn4EZhzeSMvQonpC+4QylciVKbX0IjcpegnTe4kdnWl3Jk52w2NVWac3r7ve/YQsaipT8iUPuUPO4B/22zaVXhRKSQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	MwX5Orix5DWxdfS0b7qm8p/TuenA45LfDpm/dm3U/HNSL5UeTS//FtemuBXLfm26hs1ZwMZ29kxbvBIhqyPr2ptzIEQjg3+4jmMLA/15b/lPcYyIC8ckKpixyvycpv+R8ALaoA07eEZtUKMGNOCGb3/g7xzEpQfnFltp0hjOAAdYWTlDAX5uZHtuAz9X4gS6c9HYyV4Vmz54lfBTsGdKgjGHeJHiEo2TN8nScXDK0DSiB2TSu10VFLKa/UcKFAHih658NC/lX5Q4lG5rUZsuffQP97RkDLJpDPjQ5Tf+pvVrpWjSQkz+jlf6yurRMGd3WJ0MH0F4KGZzs9L6bqcIpBC+Piygw7Z1cIY2VUhWUsScO1ZFKlFvMlkhBHpkzknaL6rnpDypk+159gVudrpOMWjJefR5DUG9akfDFfhkr9khiYvDksKcUgdOSJCBq1nzI2tQDjIeDagE3kKfbyURuK+QUL1bvaPRuqnB2mX3OBRDzWdC2Bil4pOVt6l7njuVd61+F/c3s3ElKRH7WMXHe56eKn9RuxpCaMVYgd/RfO0/oq+Qo1PLGxLPDzn7oswQjaSLBlT0ExhA2DJQndVKRBZ3A1uWTHxdmelHKeKLy/mmpZ+aj9PuN5WHMP/38wnZ
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74e1677f-8859-491d-2eb2-08df55eb8294
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:56:50.8923
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l+GshceQ+LhuAENAT3fsO/pY2C54gwxsZozu4HCMHh4CQ3XfSvS6oqKbl/eDyKBboE7J3NYE7KlDqUvAItQ8SWJNa1L4j5qPjJXDzMvTP78=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR04MB994689

BTRFS on zoned devices does not allow the NOCOW mount option to be set,
so the test is always failing.

Simply skip the test when $SCRATCH_DEV is zoned.

Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 tests/btrfs/364 | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tests/btrfs/364 b/tests/btrfs/364
index 61684059..f6716487 100755
--- a/tests/btrfs/364
+++ b/tests/btrfs/364
@@ -18,6 +18,7 @@ _begin_fstest auto quick compress fiemap
 _require_xfs_io_command "fiemap"
 _require_chattr cA
 _require_scratch
+_require_non_zoned_device "${SCRATCH_DEV}" # no NOCOW on zoned devices
 
 _fixed_by_kernel_commit xxxxxxxxxxxx \
 	"btrfs: dont propagate nodatacow mount option on files with inherited compression"
-- 
2.56.1

