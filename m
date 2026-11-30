Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036203;
	b=XLCxiTG9E315lT1bL2jq8B/yTUcX4oLDoVsAOjgF0yCfn/hk5el8iwop1vvYftP9U3KG
	 41FWqwLZ2omCX0mhAv940xd7yHCAZMS8QAU+RjJ/Uloj9g7z+6ijgyqV4rJ+cxxLQmVho
	 +IKSG69mbNEndsA8wn9dNiYmZmXsQWz6i+8wMN5HQJ2MHzD/H68bBZkJB/Uu00xBpSqZS
	 IeEtYipgWF/DRepp0/t6WVPTJQq+xsoURLEr6onoQsgN+s0VvOFlntyriZhE3n3Xw91vC
	 xk8ZQ7UHezjW1DmRcAlTmAcgyFFPL5Z2vMgePMXgS/Z9VATNL8kDAAx4C2MW9gVPn6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036203;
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
	bh=rcZ59QmFaQqFCqPZkpDkHv7nt4la38ootDs1GQi5CJU=;
	b=1uutwaAE0TDhOKOajJt4wQCe0iC+KYK58ewCY6uqqs3E+C8StyMViKEx5jFyR5AYG6MG
	 TOClUQugwpIg4SMCTUAObp5CNMS1EqUgUHwkvVK2og6/gkKiXDxucrlDOGUWk/OnAmntH
	 Sir383Mg2TmlvCyrI9eKwKwRoMu0ktinjVQ5oLuNzlewGxlaS4UypDxuBpW9JX4aW+Ny1
	 ZTPMAazxOA8lgcYyltmFiRVJ2/fsOYqbPSQPaCrgURjOutgc7nZ7NbFezZMitC7FvyaJM
	 2mGLzKr66HdBjZOL/d192XRR8PAMEcpP8vGCbMRBjC8a3DAb1WWwNxmwtx9IhCosTRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=kAQzhUL7;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Jeza2+wy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BCA606A31C
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 10:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BCA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=kAQzhUL7;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Jeza2+wy
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796036211; x=1827572211;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=75iW5reQBEVompEAPqfPE2DBQDyM2Lkfmpbo52z6moc=;
  b=kAQzhUL7i3OZpWCKzlzEZb0Qrw2ZjrwNfM4EgBiya7bw4eE6rAdLTNLH
   SHTFIuxb3FxutBhpCwnY1FlOAlEkME5NtpqXh/0Jix6tlRAfFyRKtt78R
   WX0IkIJksqE4rz/3zUVW6mWHSiuNwUDS+W0HHWn7lr4ArdlNlXkr40RTN
   GMn2/KYFiBtJNRVUUHdLmMewDew6+Lwojlfx4CTD2LLDR6GwU8+YbbtEN
   MvOb2zbDgKRANknrxc8UEpY9UzaL6+8LAC4AdUfnUbv17kpIPYnThG77s
   y3MvzT/DOUdDjab9yP4vhf1u/Yc/cVswrp1q6kmURcYietu96C43oyg2h
   A==;
X-CSE-ConnectionGUID: HUelMBHDR62reeRGC5eZkQ==
X-CSE-MsgGUID: xmSSKbB3Q9ShWqMWp2nfiw==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="161115595"
Received: from mail-eastus2azon11010054.outbound.protection.outlook.com (HELO BN1PR04CU002.outbound.protection.outlook.com) ([52.101.56.54])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 18:56:50 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hUj7qEwuh0p5sLW5moTRdWnWToquuIn+NtiwQ0B+GCKC0C4lsLTAALKwN32Q2loa8DK9+9PssJc/ROosIIzGrpBd5Jh1NC0qyNMYnEYutbevaNdjvdY+JY6BxiXTaHXySUyEk1DKoSz+xYM/Ef7uvECm7gxwy1g52ZJ5Ca8kNKPLpn51/y+kHa4SXndRtG3XPMAW534xiN7mmeDki607+qvGiJW8jwzpshmGOjwxZsio56wzNY2pN6gGOPiMxECrqHWOblv4lmatbFLPNwSfLNav1yjjGBYeOcbBhtWRtz1mG3+tln5IOhoTi2mHZLUWBcT3vMVctXf+/stOK7NgaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rcZ59QmFaQqFCqPZkpDkHv7nt4la38ootDs1GQi5CJU=;
 b=zKb+Cpz2CuQFnZXYt2kdGX6pqLvbJnKDzfwUXcqy1TcNrDktOGYm+GAlh/jsjCgu7swVWTsckmgs5wzYUVpCoWsLAong7M4qWfULY0sKyfsJKgxaQQEPltXFc6cTlztdWNrMmajUinUcQyFGVpe9Azwd8ZqrU/k4dS9c9HbZi6smy9ZBfOIsVLQgV5UHwhPr+xU1hu+Z0fTHs1iWHRMFpHl3OQyj9vzh+cYJjp2suNtZkwTj94nJ6kF0ZG49EpylFA9UgH/aC8R2vWROCThQuzalC59JE8tACu8Px4PDQ08A+7XwJ3hOdjm5kTseLJO5Y7t6ZZoVw/nGPmjOSTMfhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rcZ59QmFaQqFCqPZkpDkHv7nt4la38ootDs1GQi5CJU=;
 b=Jeza2+wy0DIiKi/N6GWacPkZgy4h9S2Fp5b9VazQtV7KwAng3DLT2dYA/Prk7q4KZ0XxA2nNHgK3r8zfnkR/miQ3bY2IpyI/NlXvYG2vv4UAwCSeL4zX++LYtlYtzt5AgIgN+AnPnTSvsTN+Ak3s+noslZlcSfx+2cVo64JwweI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by LV2PR04MB994685.namprd04.prod.outlook.com (2603:10b6:408:419::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 10:56:40 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:56:40 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Dongjiang Zhu <zhudongjiang@fygo.io>,
	Mark Korenberg <socketpair@gmail.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v3 4/4] btrfs-progs: check: detect and repair exhausted zoned active zones
Date: Mon, 30 Nov 2026 11:56:17 +0100
Message-ID: <20261130105617.1297578-5-johannes.thumshirn@wdc.com>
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|LV2PR04MB994685:EE_
X-MS-Office365-Filtering-Correlation-Id: 44e9dda2-dab8-41c1-bec3-08df4ed09cb7
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|376014|10070799003|1800799024|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
 VTk+1sMprFwV/mlNdrTOgjk7yf2LzXM4nEpFRxvat4RqEqY6GJfRGY9KI2OuB8u8+ALLK4uLP4ln0fYmfE7P9I9IJ2UDCytn4gSQhXXyhVpO0jYwatoO01yeTakL/rR6qbgNDWLiG2NfVL/pa2WzguKkw73cYVEI1sBx2Zfr8audZM1L2lVjRHw3S7k5LpYVg27ivUdvTWBB3Y6a24hrNi0Jmw0uGyTQLHGkw/8LxPano7BGhUQ5PMgJVkCZ1kqwpbrh53gVaU8FRTVrXn/1d6M3iJY93ULRMZsjXdEavFy6NusNPyaWXcf/iGpepoqLSybyESSyJVEtFUE286LRP0v4+xWEe99KPqEXYrCJsX87AcxJp1GxvPwPsE5tLv92SN5+0+zsfT+aqh8ZKgngu8QdremxOy4VQv54yRAZ5viAXvboH7U3j/DDTbF1wnmrblKJDctKYTlHImTWnACNBLuLGbnwFPUbJTjoAJSYwjozIm/F3tvYlZN5b1KWE0ecuGgDv3A/2K9o0Srw2Bx5fUuYPOSTIvjkexyg9t6YHnz0yk/+Ckmt8B/Fa70RbG8VEDbU4rfOQpKQSTDzd6Sa5j4cYYyYctIgiKtXva4BA/sD06t2AyXZsr6FZ4tHHGfUB7SFp6VyYMAOZH27lOSPwF4oIzQ0AWRRkdVqouAEuso=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(10070799003)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?QWUJFO0K5Az1ie7CdDOTaMNfv1KgLIevBzTYV0mvTFw+f/YYvnqR8luLrmV7?=
 =?us-ascii?Q?LnZ2c8DO7QTRaA3jETqUXJ9zjFgWC88NkmQz+caB9sOsZeLXPHnzmNgkXNQu?=
 =?us-ascii?Q?2ixIkGbGLZaejY+pgLJSdpqyzckvGzQLBi2cOlncaOxFdd/+kcpLQNZzTaDN?=
 =?us-ascii?Q?wJwfNK6fI2OCqfATInaBgKltHnSsGBwSQLZl2hrhdKo5JnH1DZmYjVPsz9ng?=
 =?us-ascii?Q?49uzk5cUF7bIWLdC2bMLP/kNBTTvmi9r/apQi4Ex4stfAWGSUToB+h14m0u3?=
 =?us-ascii?Q?huHhQQIMu+lEt90bdtPb02z8I0N8invTdf5RVfsFZ08qy3CPFDv9Cb0/1fI/?=
 =?us-ascii?Q?VP4cwku4JLxaF7ciLY6Rp/+NRrB7+BZcGXce2lN+DpwlBMyyKr8tjXz6dP+u?=
 =?us-ascii?Q?V25xowYFS81mUTPIL71t7Z28BDkAQWZrgJD8B5Fn5VcpLv1+fX0MiN8abGKt?=
 =?us-ascii?Q?8cHfkkqTO0ZtVAQG8rCSEAby+c7TwXc0vxG8lkKN886ZgETZ7+vEgUzKO+ra?=
 =?us-ascii?Q?p1CEx+1XHuat8HZxVPn8OxKd8uNnMY/UfjtxzDhzBA7cn+/5wDZQ+bR3d6nh?=
 =?us-ascii?Q?S/FyrFe/540XwJV/Mz6bmk6maRj2dBT8HZBOb5JdR+4xE3aGX57Eu6g8uISG?=
 =?us-ascii?Q?6aMs0OYbhYUMBs9GziQ0U6ew5p/AV7WwY0p4lQDL7/4hLEq9Jzr3HC5aiIgG?=
 =?us-ascii?Q?SNgSAkBRmNgCTwowAKAS+/uue4hwaWPVM8zCilBOSOBUNGMMP85jAkSFCN2U?=
 =?us-ascii?Q?fowj6yNtAwIpLAO2Hpsegdc0xntSGzWKukVeN90DIDiaoTPyLnchcAHJD2jM?=
 =?us-ascii?Q?gZBXruAyN5G+nfWVjZuK1XkshIdtaxSD+TAfJvHH+8Zr/H6qFJSuAwMxqqHA?=
 =?us-ascii?Q?eJGMnww45baFjI/w618ylKOPe/8876kI2qNkMtcPT+15r8qCh5Ys15uvUZX+?=
 =?us-ascii?Q?ChAIjtFZxUf6zMFlIirQfbDuOzlsmYRLk3eX1zoqtZf+mVVshfkQwAVtoXjR?=
 =?us-ascii?Q?WP9y4CiA+DVAK8MatKNVTQChgNBLcywbpNVbMkAL4y0XXiVsP51FhLb10z8T?=
 =?us-ascii?Q?TYIcpKwHxQM1o23W0xbD+B+iRgTFcVKSG0OAduyoHYsWizxVSHxgVhrBRhd4?=
 =?us-ascii?Q?DT+ZpaNHs1EG0vtN6hS3btVxLOLOHeG6ii7/z4aQYLis00HRVKfiMBacuDSf?=
 =?us-ascii?Q?wtLvEJjdobAaBnPPw8hagCHELKojGVy95Xiw/PSc2flhBpDwaCmpottXiU9Q?=
 =?us-ascii?Q?eOIHc++aCpXe7snnjANAclNassOQwv1QLBSPQQkUf+Bj4xg7rm0TPzFn+lOr?=
 =?us-ascii?Q?j2hOo1pxg51N76eeOtD+gG560Bt3Wgt2IVeQwbY9R412w6tWyBMMgvwLiLat?=
 =?us-ascii?Q?+QDoMZ6gUotIK6OR53da6sj5FSOKYRqRvDhC5oRce//wNvFmTNWUkKkr+oEr?=
 =?us-ascii?Q?iCTeZvgnkOWg+Ykmn2dyOvOVGggE0oKx7UBaACPVRgfgwbFOjkRMooIQWv/P?=
 =?us-ascii?Q?/mYAGU0sn1gmKvNLdbXbA5Cp65OgeuYTzvvFU9w1f1DGljJ8AsDJt/3LmCGE?=
 =?us-ascii?Q?MK5fGcASnmn4AqtAvBgHZ8BQdhrqcclqHao3Ynfzp6dCGy9/Atp8ixt54P+C?=
 =?us-ascii?Q?Kc55P6U0r9GAz1zhL84//Z10pVgd01nxdJxBV1WzyLkA54W0xdhUXy3QYrAE?=
 =?us-ascii?Q?o0FGQJE2uc5oRgF9Dt8LPClLLsfoXTrn7LktrBo667xkF9xDQ++fQeRTedJI?=
 =?us-ascii?Q?N8t4otl2pP3HibLK4tWrOEWwN8Bs4shSqW/Nrc9t4hEH4cJEyz2OtoN3+yao?=
X-MS-Exchange-AntiSpam-MessageData-1: mbCZIsVuDN0FcJP2vTS8ik5aExhE8nz8mu0=
X-Exchange-RoutingPolicyChecked:
	RwIvDE/9ngP8VajnPxrqQVWqfK/862N7Cs0eCvIChVE6R84S4TtdGz+SlTPxVLtfHwVmbA1A40R7QgWgPFZxVwg4waEzGhHmeJ7dD1TD9rL13VTUqeFcgrFAi5hEfTxItTXmRqyknnmXXH5tL/ReQ3JffLj5kcwceqniagelbgSBwlzzWJVqqNMexiJOTVv9I4GP7RKBAxbzzLG+zRa3THZTL+hsFsF80k8eK0NjPWFkEYTrMU2UUiicqWsCzP+f09dscK7O5WR36afjy7m/jibfFKf6A15LGmlLXex9HVqyesrI3ru2fNnmpwzSacsrkOCxqWsB8P9BpefP91Co2w==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	JmJyv2ZTN+R+jf9mFtTirz3py5zAmFdvA6JdNwPqD3rhxWgUgaQpF/mip3+vZk4q/qRQV4aVwBOiZGyNewpB/F47dWPI37oObym6vqUXA7CtOqHIyxp71VJ0j7zA3T0RkaI1HwCMN8sasp1ROS6mhe8My6M36r/LIcZEO+uTmjFUJJlD8Tp21/o2BAPATfTq26FDDBKRc7cYUyBiAABrJ4PgT0R8mG8mrH13EvKuzNrNXO/HNNE2ezQsbUoQhqi3IGEesNkL6WdQcK37vQiY5f2VgB6B3WypCFNEyEmD9bsb8cMu4+T1RTQXeKqVzTlYSC3+mCX1t2qa3CieJlo7bfyqNMdgUtgrxstt18AgXa6Rz2f4l7ovJF1FEfIr62DOvfrcIAoPzC2Qx2CtPGvJwugog9p8fP3fLVFavc8dSI5Go1IEsacdnOJ+nvaGH62C9MU0Qm+olNXkCVmXOeBIdreXEt3nrqhfdDyNu7M5XqamuM61QDUE21x1Enj9UINVidi5k7LDD3yJkUHUR3Df47xNSiDGGio8zsF1rdeZj/DV/ORkNp6xKP4uJRXyvvryKI92nrYNynWvTe1I6NN9kXBqWxE5W07D6q1N0Z1+y+M4kCFZL+6Xs2jXbFICwj10
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44e9dda2-dab8-41c1-bec3-08df4ed09cb7
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:56:40.0082
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZcsoZK+yhewOslVvab10LbQr7UE+lSztKMRMgaAleRmuA19DfdYNeMYZiNW+XTLyqLq7CagGCYFCIJD8HPRrGQyW4A95pFNrAKSzj7Hys/g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR04MB994685

Kernels before "btrfs: zoned: don't release active zone reservations
for conventional zones" can leave all active zones to data. The first
transaction commit after mount then can't activate a metadata
block-group and aborts with -EAGAIN.

Report when the active zones in use exceed the kernel's limit minus its
metadata reservation. With --repair, finish the fullest single profile
data zones until it fits again, plus one zone for the relocation
block-group.

Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 check/main.c | 193 +++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 193 insertions(+)

diff --git a/check/main.c b/check/main.c
index 86369b1e..590003e9 100644
--- a/check/main.c
+++ b/check/main.c
@@ -9156,6 +9156,194 @@ static int check_zoned_active_zones(void)
 
 	return ret;
 }
+
+static bool zone_is_active(const struct blk_zone *zone)
+{
+	if (zone->type == BLK_ZONE_TYPE_CONVENTIONAL)
+		return false;
+
+	switch (zone->cond) {
+	case BLK_ZONE_COND_IMP_OPEN:
+	case BLK_ZONE_COND_EXP_OPEN:
+	case BLK_ZONE_COND_CLOSED:
+	case BLK_ZONE_COND_ACTIVE:
+		return true;
+	default:
+		return false;
+	}
+}
+
+struct finish_candidate {
+	u32 zno;
+	u64 left;
+};
+
+static int cmp_finish_candidate(const void *a, const void *b)
+{
+	const struct finish_candidate *ca = a, *cb = b;
+
+	return ca->left < cb->left ? -1 : ca->left > cb->left;
+}
+
+/*
+ * The kernel keeps active zones in reserve for a metadata, a tree-log and a
+ * system block-group, and only activates metadata block-groups when writing
+ * them. If more zones are active on disk than the kernel's limit minus that
+ * reservation, the first transaction commit after mount can't activate a
+ * metadata block-group and aborts with -EAGAIN. Older kernels could leave
+ * filesystems in that state.
+ *
+ * Mirror the kernel's limit and reservation, see btrfs_get_max_active_zones()
+ * and btrfs_check_active_zone_reservation(), and finish the zones of the
+ * fullest single profile data block-groups until it fits again. Leave one
+ * zone more, for the data relocation block-group activated on mount.
+ *
+ * Return 0 if fine or repaired, 1 if a problem was found, <0 on error.
+ */
+static int check_dev_active_reservation(struct btrfs_device *dev, int reserved)
+{
+	struct btrfs_root *dev_root = gfs_info->dev_root;
+	struct btrfs_zoned_device_info *zinfo = dev->zone_info;
+	struct finish_candidate *cand;
+	BTRFS_PATH_AUTO_RELEASE(path);
+	struct btrfs_key key;
+	int max_active, nactive = 0, ncand = 0;
+	int shift = ilog2(zinfo->zone_size);
+	int left, need;
+	int ret;
+
+	if (!zinfo->max_active_zones)
+		return 0;
+
+	max_active = btrfs_get_max_active_zones(dev);
+	for (int i = 0; i < zinfo->nr_zones; i++)
+		nactive += zone_is_active(&zinfo->zones[i]);
+
+	if (nactive > max_active)
+		return 0;
+
+	cand = calloc(zinfo->nr_zones, sizeof(*cand));
+	if (!cand)
+		return -ENOMEM;
+
+	key.objectid = dev->devid;
+	key.type = BTRFS_DEV_EXTENT_KEY;
+	key.offset = 0;
+	ret = btrfs_search_slot(NULL, dev_root, &key, &path, 0, 0);
+	if (ret < 0)
+		goto out;
+
+	while (1) {
+		struct btrfs_block_group *bg;
+		struct btrfs_dev_extent *devext;
+		u64 pstart, plen, chunk;
+
+		if (path.slots[0] >= btrfs_header_nritems(path.nodes[0])) {
+			ret = btrfs_next_leaf(dev_root, &path);
+			if (ret < 0)
+				goto out;
+			if (ret > 0)
+				break;
+		}
+
+		btrfs_item_key_to_cpu(path.nodes[0], &key, path.slots[0]);
+		if (key.objectid != dev->devid || key.type != BTRFS_DEV_EXTENT_KEY)
+			break;
+
+		devext = btrfs_item_ptr(path.nodes[0], path.slots[0],
+					struct btrfs_dev_extent);
+		pstart = key.offset;
+		plen = btrfs_dev_extent_length(path.nodes[0], devext);
+		chunk = btrfs_dev_extent_chunk_offset(path.nodes[0], devext);
+		bg = btrfs_lookup_block_group(gfs_info, chunk);
+		path.slots[0]++;
+		if (!bg)
+			continue;
+
+		for (u64 zno = pstart >> shift;
+		     zno <= (pstart + plen - 1) >> shift && zno < zinfo->nr_zones;
+		     zno++) {
+			struct blk_zone *zone = &zinfo->zones[zno];
+
+			if (!zone_is_active(zone))
+				continue;
+			if (bg->flags & (BTRFS_BLOCK_GROUP_METADATA |
+					 BTRFS_BLOCK_GROUP_SYSTEM)) {
+				reserved--;
+			} else if (!(bg->flags & BTRFS_BLOCK_GROUP_PROFILE_MASK)) {
+				cand[ncand].zno = zno;
+				cand[ncand].left = (zone->start + zone->capacity -
+						    zone->wp) << SECTOR_SHIFT;
+				ncand++;
+			}
+		}
+	}
+
+	ret = 0;
+	reserved = max(reserved, 0);
+	left = max_active - nactive;
+	if (left >= reserved)
+		goto out;
+	need = reserved + 1 - left;
+
+	ret = 1;
+	error(
+"zoned: devid %llu has %d of %d active zones in use and %d reserved for metadata, the first commit after mount can fail",
+	      dev->devid, nactive, max_active, reserved);
+	if (!opt_check_repair)
+		goto out;
+
+	if (ncand < need) {
+		error("zoned: only %d data zones on devid %llu can be finished, need %d",
+		      ncand, dev->devid, need);
+		goto out;
+	}
+
+	qsort(cand, ncand, sizeof(*cand), cmp_finish_candidate);
+	for (int i = 0; i < need; i++) {
+		struct blk_zone *zone = &zinfo->zones[cand[i].zno];
+
+		ret = btrfs_finish_dev_zone(dev->fd, zone);
+		if (ret) {
+			errno = -ret;
+			error("zoned: failed to finish zone %u on devid %llu: %m",
+			      cand[i].zno, dev->devid);
+			goto out;
+		}
+		clear_bit(cand[i].zno, zinfo->active_zones);
+		if (zinfo->max_active_zones)
+			atomic_inc(&zinfo->active_zones_left);
+		printf("Finished zone %u on devid %llu, %llu bytes left unused\n",
+		       cand[i].zno, dev->devid, cand[i].left);
+	}
+out:
+	free(cand);
+	return ret;
+}
+
+static int check_zoned_active_reservation(void)
+{
+	struct btrfs_device *dev;
+	int reserved;
+	int ret = 0;
+
+	reserved = (gfs_info->avail_metadata_alloc_bits & BTRFS_BLOCK_GROUP_DUP) ? 4 : 2;
+	reserved += (gfs_info->avail_system_alloc_bits & BTRFS_BLOCK_GROUP_DUP) ? 2 : 1;
+
+	list_for_each_entry(dev, &gfs_info->fs_devices->devices, dev_list) {
+		int err;
+
+		if (!dev->zone_info || dev->zone_info->model != ZONED_HOST_MANAGED)
+			continue;
+
+		err = check_dev_active_reservation(dev, reserved);
+		if (err < 0)
+			return err;
+		ret |= err;
+	}
+
+	return ret;
+}
 #endif
 
 /*
@@ -9172,6 +9360,7 @@ static int check_zoned_active_zones(void)
 static int check_zoned(void)
 {
 	int ret = 0;
+	int err __maybe_unused;
 
 	if (!btrfs_is_zoned(gfs_info))
 		return 0;
@@ -9180,6 +9369,10 @@ static int check_zoned(void)
 	ret = check_zoned_active_zones();
 	if (ret < 0)
 		return ret;
+	err = check_zoned_active_reservation();
+	if (err < 0)
+		return err;
+	ret |= err;
 #endif
 	return ret;
 }
-- 
2.56.1

