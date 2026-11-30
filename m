Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036198;
	b=UKKAfBgLra24/8OgYqiSNajpGVqsY+yFN+b9CQFdYY98MQTvROpCutLsT6OnQDmsR7/N
	 hdDw0hXfy3nSpiQQNst0U7dMdNAA+6cGtrjfzCtYAkM0F/BKu1QROCQf1//lmd+FbEPi2
	 OvaOI8GOmF7ajoAkcdLzLkDcuKTpthcdIzrd2r2nCHoxt2WCeAAuDFYwpEqO2ZO2dqxqj
	 BzDYotfUcQ7nvronLJ+UfQND3gOt/axF7TzdPZgkHUjdoGg7vyaebufwvW5KrZRM25d1/
	 XrWkMw5Vr2TduigadSYDdxCxI1+c0zAo8OSm4WsuyGwrXdwjwJ6UVG91vGdLdHuz9WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036198;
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
	bh=6mhdVeAtFbPS1rdDqBVOcYCkYVoU1HteE0NADe+9y0o=;
	b=bZbnvUTEBIh7e5HC9sthdMtq+muF2vc9wqwIH0jTMtBwDUUPPSW0BNsZ09UgJNW6Obvo
	 fFlmDmO5uM5mtvpnnyLr86ktNF+8re/93FpZEeiUv8PrgYZXtJ5iUm8hFrFv48P421UCq
	 0lfPlN9rfgiVJr0PHb/vaS7ePYnEVi/obHTXrDUdg0yTlIfzWRQ9NYKJrK7v6fd6Jm+uG
	 ztXKA3HPJkAHgsH6ubz84rLQa8Fdj5O+OCZITkWl0V+j1GmRHp4USFZ+ij2WCQZRSreS4
	 uF8q1PGKGOMi3sDIGtCU0SuWPAH0g7atyI28lyv+mXznAjYVHHN5y61GKciTQaIWGGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=LxtM4j9g;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=lTlWWuCD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B168606A32A
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 10:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B168606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=LxtM4j9g;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=lTlWWuCD
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796036197; x=1827572197;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=gs4pnfh2wWWCMMDubn90bFlS64B61LgOWW3reMpm82U=;
  b=LxtM4j9g0U1g1VvBkq/q1HZzRSKZVARmO9VlzjdutmAfHGN/1f+XN4oW
   CP9U1X0ixc7IQlc+HIItCJK1dEhhndsVx6m9I6AskDdnTNV4NumAbFpiv
   +pcWLdYQZbrE/12IjXkrRutIS8E973ZLvsPMQT/7csbCRaYmq0B6J4wmo
   Mt0j4RtiSp0jVoyMRFM+rNkY05pMTFxm9uhaGP8CPOL5KLQUTsJsun9ro
   Zb+3o8v79aqpaww8AneCSam+fbCtbrJbhKayniBFs+T7B4Sh1VeqWPAsw
   ngeGkl5wgtP3pGEr1Er4wegRovy6yU3Id/dg5sFndAjZ0Cw2AXbK4BYKK
   w==;
X-CSE-ConnectionGUID: 3w7qY0geSaOP3BYdBlZDrg==
X-CSE-MsgGUID: M+alcGGqQuW7El+ARBPoFA==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="157848781"
Received: from mail-westcentralusazon11010070.outbound.protection.outlook.com (HELO CY7PR03CU001.outbound.protection.outlook.com) ([40.93.198.70])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 18:56:36 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=elhoEdTSeREZ6OzdgG1kncK2gVg/xRVbkY1bfhX5sV6u/Edl/G6dQ2ELpX1mjbTNzpOBYk5isGyRiAht4XdUu6Ny1g47V3VEVfTuHNr2ttUIvI6N1oDJ6Gejk2LpA8yDc+vCeb0zIWk85D7eMIxCvmM7oF+DYVCYeAxfmUXcPKFC3cL6fyoM90AdxETnwX3d4tnPTN351+W9nY12GnS5aNOuJat/EygtjPMxCLOQ/DF8CvljUD2xt7u4XYnZelCY8+q9QCS5rd0G0pzbM9cdXg5rGmJidTi+IHtWMic8XHvMAlWmLFmnD828P4fIGQ6vd2JagnuBuxn+vJCgrufNgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6mhdVeAtFbPS1rdDqBVOcYCkYVoU1HteE0NADe+9y0o=;
 b=UEOtf4AbvRGemwBPNtplNApfOA32Vxzx2m9t6aIz6LIyoKBqNub/6lir5sPQie7dGiqmy0tC7l5B4a8aEPJ9AfLo6J909r/6XiHcGT4twpeWwvZ6VViCGwiLzdA/mmqxOMf8YyyJWmg40pVQbu1kMWiyVhljKlU8WeeEsxNFEpB+n6nDXMh+miMvWotXQuBdmBNfdr7fXJYpSebgHle6lzEvHG687qvl2oGDjo9b5rVzKZ9QTmeYS9oUwakcIAiMHyYsV1pvvklO9hJEU9NkYN5fPfZqyRcXrOjc2Qj9wC0kRglgmlHHCdaKB8BgI9fXjP+EnMpvaXgXN4Hjwvo5/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6mhdVeAtFbPS1rdDqBVOcYCkYVoU1HteE0NADe+9y0o=;
 b=lTlWWuCDwjUa4lLeHphTzrmxymQ8TY5f/Ka40eJiXGUqtP6TWacLuLarugcvmRws5qic31uXz9wEepi2sBr6vxW6ELtqt/+Krk5dCxaf6mEAkQ7vylS1Nu3xnjMCKAzbYiQTcC5JW6c8keTlf1laqWau1r6s4dR/Movi1wN/aT8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by IA6PR04MB820133.namprd04.prod.outlook.com (2603:10b6:208:5eb::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:56:35 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:56:35 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Dongjiang Zhu <zhudongjiang@fygo.io>,
	Mark Korenberg <socketpair@gmail.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v3 1/4] btrfs-progs: zoned: use cached zone reports if available
Date: Mon, 30 Nov 2026 11:56:14 +0100
Message-ID: <20261130105617.1297578-2-johannes.thumshirn@wdc.com>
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
X-MS-Office365-Filtering-Correlation-Id: edd80077-4df5-4cff-81f4-08df4ed099cd
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|376014|1800799024|10070799003|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 plKIz1vYUCgrUg650moBaewTo76TdQGMneYuYUMrrvLll4Xkx7RHeqrD/BB44RNNgF33AHNjkj8CUvw76OVipO+W0a7gUtTS96gRDVmLlsi2k4SX/vQQGwP/hMfGzC6FDjUv5SAdn62kGkX293Tt1f4NLPY2T4uPpGeqM8U6rwUCY3sTsQj0qGIehWMf5UoH9815S6BvkmilUc8MRilXCOspWoupkyy57YOYfINZvJSl/Olnm8d2vUVu82UH7xk9rm2DTAET9deVrDgTgyif7rB6epOmy7t3UhA+qfXH1vljG7BdRBZGAaElBCHwDf213mxpvMD1lxCWn5Ye1T3mdDzE5YgjAB6sl7t4PP9so/p5lDosV0LbE0nl+lqZPzSakdhtN12dK5nO+IykDYB7Aj6l4HhsljwVCroAXYX4q/BqExb5tZpFkNJvga1dNsqn6v6/bQ2i8Yz+PcbFz9qYstAI/0skRi7zgxaxuhZwyi+AjDJyuZmf8rAAjTLf/r4FthI24MhLSEmWfRZ0RUMrJM+dbnUWV4fO4cwSZNX+Z+CMoAkrE60y8uWPLBZG8/YFYMAFhwAhgxljWc9CHUPyobTaEUHnwu0GFt6ZFAF7yGJav6FQqeUionBkzarzCHAHZ43aJoHSht62qXUqEnZtV3lH6idV3GZMgzXZvfs5kAg=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(10070799003)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?lXJoB7wBBzmTXrB3QDFPyDUboXAFp0v7YfwVyAJNQOzdj4rhzGNmTKrd55WF?=
 =?us-ascii?Q?3/opzU5kj7HVo/2o1E1ZTktvkqsBmqeq+hb8qoRt/RrcVDFAW8VW/hAP4pyd?=
 =?us-ascii?Q?o34zO+ou5duIODQ2cCc6GiEHdWTgyrKeU4WrxkPts/JcYaUO8Mjw9O8fTQ85?=
 =?us-ascii?Q?zcRC5NM3dw5m394l2mHpW1SK2qNK5NibVPw8G/QT+vSrxxRhVFbCCpmodJcf?=
 =?us-ascii?Q?vcQem23Vp8K/HtN8c0TeHp8sdT9QqiLqXohMPc6sq7zUWhXpXINRL1D7mR85?=
 =?us-ascii?Q?bFz3HI/FDVZLsloX3UBRSZEaF3wPqNYkiAWuYv7qko0FNns0XkfkyJ8KQqU4?=
 =?us-ascii?Q?qekgldyXAD/MBzOt4J1XY/ShI425pylNYbZ+PJA5g+Ep31YDY72mixt0WY0d?=
 =?us-ascii?Q?+BpreUfoYnjaEkHnrcT9ZhyYqDj0c7QG063bJwjgPNrH+TiDs0NyJHa0kqpM?=
 =?us-ascii?Q?gln+uwXsDBaO8va0J0WvLTOiLtDuLpQnmwWuanhpggKdgYRs7PHthT0O1Xos?=
 =?us-ascii?Q?IYo82g6m3HIwaVGsMv5s9Hbl5uuXH+EL52Q/Rg4StvC4yR6geAxJ3uTvXb6p?=
 =?us-ascii?Q?SPM197mP8FwxsKHYe6oszXNsPk2qINhQY6ZLfGn0a/npzVDBiJIJuCH1cptX?=
 =?us-ascii?Q?7AjeGPKP1BlpjtrgR21gAD244k1riMnAHnrcwYBKYH74kJBdyexccEA+xlJC?=
 =?us-ascii?Q?nQAtG8KL7kQs9ZayTbaaHbms3Q2xZ2pkfZiY0Z2n0v/VpEO8lXTD5MjwymkR?=
 =?us-ascii?Q?Wsxfx/w579x3OQ7WSg9TTudBV/XwCzorsfWGPOG34PBa6UvjKLiNnEaXMWrN?=
 =?us-ascii?Q?U1nomJ+6z4kU5vRMkysIItPL1vINTaCJrfFYFPtOpX4sKi3aWvCnOIfJc9Z1?=
 =?us-ascii?Q?3LgM93S+8pT0gQ8yElqXaI7/q8cTt2soDDR7AIeip2i0WolTkYmhmwzcaKP0?=
 =?us-ascii?Q?fAOks0e6h7VfiHy4ev1z95z/3sLqHRVYPDetSLRruzSpjXQmf/W4jArBhySS?=
 =?us-ascii?Q?0wjXvClETuEl/zzyRieIAN2peIBSFqeTrpqwBcg95svfaS3rtLUtOUgf0BCy?=
 =?us-ascii?Q?Ax+VeCVOHagZPD4FRnDXF67IpZR3FF7IPO7sx79+FZy3gSgN/dzghzSrpcp5?=
 =?us-ascii?Q?DWS/8Ie5eCSKoD51nClT2tZiA4ZflSfBgKkpIntuFB/31FrHI00Zw01/gW0M?=
 =?us-ascii?Q?42vAbzmPc6688B+eoKeZH+K3FDHOff/VmF4C9GS8vaCXSUDuUXCBBDaneYCu?=
 =?us-ascii?Q?GCxZN3mbJCZCHVMToBl/xLQUHCGkeQ385K+z/pJJAHBJuwjegXzbw4+1sZLm?=
 =?us-ascii?Q?e2jJt4vOxruNO5hwiDI1xwDNH0xeU5oiq7vPa/U1xVL0s2/93tmUjXtFKpbR?=
 =?us-ascii?Q?wMshtYbitp3QF7oxjHUWF2l0zxDWbNbRSIGJiY6vjFzJXFnHKqrEyHixo2/t?=
 =?us-ascii?Q?kF0EfheosbE+aYyhMlQ7eUpSgqqWt1TFIKbiGXuTCZ/Dw8hDdHOvg7rB3RMv?=
 =?us-ascii?Q?Z0Ul7FghGkRxr58GNXWU67ppiXhZPEg9H43e2K7i07A/o7U7McGLunDsyVtG?=
 =?us-ascii?Q?vhujYY0ORJJ7zY/wNJh4fazm+Sx9DcO8XFnqfvolK3OYE2ty8sNOF+RG9vQM?=
 =?us-ascii?Q?Y7kQn+i62le+5JU0/Osb7V/pkAGdsIdJsna7xGnqMNbGAO8HFwtftUEFZBhw?=
 =?us-ascii?Q?KsVOKgsiO1fX0xIL6gewJeu4McN6/N2dEu7g4aBTWpVmAiSx16/YXjz+JUGE?=
 =?us-ascii?Q?BohVBIJCrOwD0kBdd6xPha6Q+DOOlZiLPvJpgEAzw2nceJKYZgIzFbEByakn?=
X-MS-Exchange-AntiSpam-MessageData-1: vqcyYjSFSc7wvjtACGF8Zo930hXvGicQUSw=
X-Exchange-RoutingPolicyChecked:
	TgcQBmkgWoIfvGNM0G6olPQPDoDoDxnHIfRzrT1c/7BQLVTP5ZcZariISl3BsKVJZTA+4RYxCXqmMIidUkQlZhoRzHcgZAtn3Hb2T8KwIwJrcx2BGOEfOMyDoiEXiNMUeQn8/PBYawYCaFHkdqhDUbr+ZxIy0o01fKO8T56GFZ0yFS4D/UQr31pi63ZKqI3f+NiV6NvTuuoqXk0OQWFv6oD7e1SON7ZuObVKt9GxHo5V/ZPVKc4Ko9LBXlK/qc9O7xMkbyiVXBUsyzKszrJ7R+uL6J66NhfYSk9ZrSmaDF0M54eBEZdemGuQnEnF342e4/6ZQdA/WIrnROeCRgWVNw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	uOWANgs4C7L4GDbi/o9+Es/Tsa+PO1j1JMLKmFg7uqtiIEdkz8hm1rnSS/aZTY4mNDTEKlz7SfgRlv6Mqnp/UroVPCtVN4+QHJ4Kng670n6OEtiLc0zEGWg06d6GVBIgkaxqtpVpolBu7xd0q2IN6o3EEGKWmyMYO0AP26+57Qv3jvlr6x0NKBtyq0LqaYoZF283Z9Til4frzLithSgHLShhNBaI7rukJ6ppcwPiR9ERMENc/N2KPLISedinWToCqKzHVgew3GQBr9+Zcy1Te5mZ5wE5S/89xcETap2p6zHQwFqzOZDyEaQoCZZ98x2ef+VJfAURvS+3kItR8vsb/GzaY3tR9ghbvW2jKUuZLMooWcETWchd1k7ia8RzOiqmCZtPwBn+Zlg0xJoq7hjA4+6Rjc5tCx/5IkdAzIt55Pq/NXXHyKdUM8RyhNo8tCbVi9N8xRFJp1gCv/zIZzJv65rsiukhC19MT4Nh3ZvbYr+KnWciTIHfaswDlLzvDzq7hbijduB3Fpp6SjYLVhjj6Xb+P9hzrFhKuyJ3cdNtREBWnnN4diaRJUHUWC8mslg/q7bkrd7vfFGPR5M/93D94aZpPigPplS37+arZs0XwknGExfCJmsdnrsBbZ++lF3O
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: edd80077-4df5-4cff-81f4-08df4ed099cd
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:56:35.1394
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FfYojVN3EaJnLv50nQAquNahqGfbtwSLgbbd/bG/u7cMZJ1hFGq1Mlive3g1OZq58E3nlJmXJ2Dscqp0UucTKd27Ww7z09/hdLH2ozvEWUM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR04MB820133

Since Linux 6.19, BLKREPORTZONEV2 with BLK_ZONE_REP_CACHED reports zones
from the kernel's cached zone information instead of asking the device.
Use it when the headers and the kernel support it, fall back to
BLKREPORTZONE otherwise.

Cached reports return open and closed zones as BLK_ZONE_COND_ACTIVE,
handle it where open or closed zones are counted, and provide a fallback
definition for older headers.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 kernel-shared/zoned.c | 35 +++++++++++++++++++++++++++++++----
 kernel-shared/zoned.h |  5 +++++
 2 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/kernel-shared/zoned.c b/kernel-shared/zoned.c
index b4ed4702..a06abdea 100644
--- a/kernel-shared/zoned.c
+++ b/kernel-shared/zoned.c
@@ -272,6 +272,31 @@ static int sb_write_pointer(int fd, struct blk_zone *zones, u64 *wp_ret)
 	return 0;
 }
 
+/*
+ * Report zones from the kernel's cached zone information if possible
+ * (BLKREPORTZONEV2 with BLK_ZONE_REP_CACHED, since Linux 6.19), which avoids
+ * a device zone report. Open and closed zones are then reported with the
+ * BLK_ZONE_COND_ACTIVE condition. Fall back to BLKREPORTZONE if the kernel
+ * or the headers don't support it.
+ */
+static int zone_report_ioctl(int fd, struct blk_zone_report *rep)
+{
+#ifdef BLKREPORTZONEV2
+	static bool use_cached_report = true;
+
+	if (use_cached_report) {
+		rep->flags = BLK_ZONE_REP_CACHED;
+		if (ioctl(fd, BLKREPORTZONEV2, rep) == 0)
+			return 0;
+		if (errno != ENOTTY && errno != EINVAL)
+			return -1;
+		use_cached_report = false;
+		rep->flags = 0;
+	}
+#endif
+	return ioctl(fd, BLKREPORTZONE, rep);
+}
+
 int btrfs_reset_dev_zone(int fd, struct blk_zone *zone)
 {
 	struct blk_zone_range range;
@@ -285,7 +310,7 @@ int btrfs_reset_dev_zone(int fd, struct blk_zone *zone)
 
 		rep->sector = zone->start;
 		rep->nr_zones = 1;
-		if (ioctl(fd, BLKREPORTZONE, rep) == 0 && rep->nr_zones == 1)
+		if (zone_report_ioctl(fd, rep) == 0 && rep->nr_zones == 1)
 			*zone = *(struct blk_zone *)(rep + 1);
 
 		if (zone->cond == BLK_ZONE_COND_EMPTY)
@@ -410,7 +435,7 @@ static int report_zones(int fd, const char *file,
 		rep->nr_zones = BTRFS_REPORT_NR_ZONES;
 
 		if (zinfo->model != ZONED_NONE) {
-			ret = ioctl(fd, BLKREPORTZONE, rep);
+			ret = zone_report_ioctl(fd, rep);
 			if (ret != 0) {
 				error("zoned: ioctl BLKREPORTZONE failed (%m)");
 				exit(1);
@@ -441,6 +466,7 @@ static int report_zones(int fd, const char *file,
 			case BLK_ZONE_COND_IMP_OPEN:
 			case BLK_ZONE_COND_EXP_OPEN:
 			case BLK_ZONE_COND_CLOSED:
+			case BLK_ZONE_COND_ACTIVE:
 				set_bit(nreported, zinfo->active_zones);
 				nactive++;
 				break;
@@ -511,7 +537,8 @@ int btrfs_reset_zones(int fd, struct btrfs_zoned_device_info *zinfo, u64 byte_co
 			continue;
 		if (cond == BLK_ZONE_COND_IMP_OPEN ||
 		    cond == BLK_ZONE_COND_EXP_OPEN ||
-		    cond == BLK_ZONE_COND_CLOSED)
+		    cond == BLK_ZONE_COND_CLOSED ||
+		    cond == BLK_ZONE_COND_ACTIVE)
 			return EBUSY;
 	}
 
@@ -669,7 +696,7 @@ size_t btrfs_sb_io(int fd, void *buf, off_t offset, int rw)
 	rep->sector = zone_num * (sector_t)zone_size_sector;
 	rep->nr_zones = 2;
 
-	ret = ioctl(fd, BLKREPORTZONE, rep);
+	ret = zone_report_ioctl(fd, rep);
 	if (ret) {
 		if (errno == ENOTTY || errno == EINVAL) {
 			/*
diff --git a/kernel-shared/zoned.h b/kernel-shared/zoned.h
index 2d01da7d..7dd86e4c 100644
--- a/kernel-shared/zoned.h
+++ b/kernel-shared/zoned.h
@@ -31,6 +31,11 @@ struct btrfs_fs_info;
 
 #ifdef BTRFS_ZONED
 #include <linux/blkzoned.h>
+
+/* Reported by cached zone reports for open and closed zones, Linux 6.19 */
+#ifndef BLK_ZONE_COND_ACTIVE
+#define BLK_ZONE_COND_ACTIVE	0xFF
+#endif
 #else
 
 struct blk_zone {
-- 
2.56.1

