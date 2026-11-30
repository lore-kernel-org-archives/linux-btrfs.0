Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036199;
	b=m1FpGAVl++DBujh+z3/Ar3uXufx9vD+WASU1T2ZbDTo/qbGb5/qJcPK3D2q5p3/R08AL
	 htw4q0RcYIZTgzRCMwWbtN2H2WtrP6JASRynT3uYF8hscoKeFf2tkZW/669/VPF5ztlq1
	 h3Pqewz9zSHl4bXto5iJthg1o1TmOxZiy1ulx9v+C6HxIpDoAivD4fdUnmR2P321E7taT
	 1xbn4JpYLWcUxopOJ50w1eMHxPog98IZm8P9sSdqMxCDTXQr4lRb2dwdLfVs8yEJ/wHer
	 sYhx1WYKNjDGY4SGbjvL4zjuPt3fXCNQgFvMrIt4p/Sk7t0KnQsFR/U3ixOASJC9bGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036199;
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
	bh=YhNJUWEbjgDvWySPa5Sqt8s9pnUKgboJsXpJneu1H9A=;
	b=SwZwaAWS+yY9fX5iy7O7O0kKPgq7mljKOQephKHG0iSR1fotUCWQPiUsEsisrdrBEMXR
	 Z3eVUpn/UVkCzIcY1dKnABaLoKQN9Uqe3NY5UehStK77ocNLnfGGZ+yO2wNCMp2lXlOi5
	 yyr0fik3zN3lQbSYiTc52QLh4estCKd3FPTU5Jlen0407bLqoe/crQS0JikMA6ka7/KBa
	 /kiA/HmDv05fTpK714VStnpxXjGuk77jYJCBtGRGxnIFCg6wUTD8HS4+RHKY1MEekWwTZ
	 GEFQ5piZQcr9tLspGj1BnQp65s2Wokft0v9zHrStP2CIFWL+ybXJzKJ1jAT/fbfbsiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=rjh8X1Q2;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="Xtv/NsY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA62B606A685
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 10:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA62B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=rjh8X1Q2;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=Xtv/NsY/
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796036199; x=1827572199;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=BxnPLnZe1RaBKRFePzOtaYvgfqacsCBbX79jAhyLF1Y=;
  b=rjh8X1Q2+C107mxPYfzedArpFE1r5TcmjSEBkOJxLnlOcXVQ/brDiTW/
   e49tCOj1spNRTHBrbyxs6P/qonDyxNjbAUA+vELmtvCCY0jwsNQd6uWP7
   pmoR2hpQIV0srx+YvFkDDood1msCOPrX/uSRSKBlEdrdB6lOoVkImshRh
   lKf4lXystcNgI6jKyTTfUKe5QCoqKwtNw6XtUVCRKspksYI1A9SkFdNqN
   8M/+L+fVNkVLKV5RtNDs6Cvr7NhNeiVXTSF8U2l2q40xXa38w2Psf48Vl
   5cNDrs95FiG2GOBYmCwPWMPA2IOD+yf5R+Q5kM6e+rfHnBETzPvXrFlYE
   w==;
X-CSE-ConnectionGUID: K358m79pQtycWHd/P/Jcyw==
X-CSE-MsgGUID: iaEddwKuQKm8USiZYKh3gA==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="157848788"
Received: from mail-westcentralusazon11010031.outbound.protection.outlook.com (HELO CY7PR03CU001.outbound.protection.outlook.com) ([40.93.198.31])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 18:56:38 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wLHkBHJQ1216HO3BBR/s01o9F9l5jymTePbhyuvJyklFCQf22F+1DPICtOOZu0OjS6I5KTWarJPN1qCYrY55oL3ETyi82EwAmmy1HRWQqATF9D3S92TU5r3gbQC+gf2OeHJxBswdeF6lLlv/LM+0nJn0qhi0HcJ8fn3DYsSCzUJJS6IoxlTi4Wjs42aKUAn+PGpH6SmrjOT9BaBeY1zt5RM3p0vs+/NK3cwjrvLbWg8+atxLfa0FdPO6H/JrxWu9AUVVRZ/yqYcg1exlq3H41Ch72DIc9o3JEkoAB5geiBptJUBqzOBzGe63cR7uq7Uv9iknEen471VrmSLjw8imqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YhNJUWEbjgDvWySPa5Sqt8s9pnUKgboJsXpJneu1H9A=;
 b=tP58wf5EDLqUgj9dRzWH+Smj6QIEPyKK50/LLWRPgWXZWxBJSPHdvRe7VrNspYN7cUHQtHzZI3uhbgtepCFp5g1n96O4rM6mNVJeTRE8kBF9E4nI2kpi6Ts1ANzzlsQ/w4s6KPJWXtta0OU9qkbtTot7RHZtzXmX9NM4FdC/l/kwwR4wvXA2XHJ0iNGjTYFWTYkBdFIlV4SoUyedKdEygnorpcAyLwwva7+zlrizsJwK9VmeWt7De7k3LrYydszkkai3/KcWNr+B5fNxHzqURhQL8SNlDFeyMWlANF78XlhOpMqF4yiOqWbvOa0cxKEJ5gx+H4tQZWpNpvNHeNvVlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YhNJUWEbjgDvWySPa5Sqt8s9pnUKgboJsXpJneu1H9A=;
 b=Xtv/NsY/5Onh9R79Ya1PiZ27c8QVGY5ZxOPk0B7JqnUZ2IVNc4N5CLW7X/V7k7OgZN5JEa3IXm0hzQWrG9RU2uYXT1PAGCxbjGo4cEThk+76oLe+uIRoQU2Yzhz/L9lGW7H1FnlkBL2h7mojBpcWXpnkZbApg90vBZXj3xXAiuA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by IA6PR04MB820133.namprd04.prod.outlook.com (2603:10b6:208:5eb::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:56:36 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:56:36 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Dongjiang Zhu <zhudongjiang@fygo.io>,
	Mark Korenberg <socketpair@gmail.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v3 2/4] btrfs-progs: zoned: add btrfs_finish_dev_zone()
Date: Mon, 30 Nov 2026 11:56:15 +0100
Message-ID: <20261130105617.1297578-3-johannes.thumshirn@wdc.com>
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
X-MS-Office365-Filtering-Correlation-Id: 29b986a6-42d4-4451-157f-08df4ed09ac1
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|376014|1800799024|10070799003|366016|23010399003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
 hiloUENA5vRv47BPXxeOvgwUdYJ8fLJhRND3Bt/3hKuS3BRLeF3VK3od6L08zRNG2/B/M4l+p0n46ZrT3w1hopNaTFu8CTNaoTfDs3wtspLK2dBSp3jFF58Yo1RueDy+z9epi1YU6KPTf2pyYj1a87BPD3teMz2+Gu3FwgM5bLttuFEZ65rCeQo7xyyGP+8rXDtCLk3xGvSC7DwiQb9fUPIJkwZi47bJT1M6RPspYyFw+LvAPPGw+1v0Nwnq8sBu7/iCJICO5Em2wSaav7w7mHFqloTuwSL0AoAEubirpHJpx1CzMNvEIY3LdMYkj8CX2ygPmASC9p2PmtG+TzdzgeZWZH6+4FPXYz9nSmJ21C4iFY2yWA/glG1ypJ6ISeWTEJxgjNsO6pG8gS92Y8W44kPeysMX2rO5f8fAP0sIjaU78DuNNYkd+I2pbHN+MkYA24c5VcdKrM780SOpMQJWpKKwmdhkzM91d7K4gXUTSnZBQJ6kCPV/ZAF5iNjhIawXsYqQf6hFrEMvJNgWwNBDWWDEXLI32BjMm97yAEfXoNZsKY2g2KkhhyfGpHQvaJTVTco8tsIBhNX2vl52SlPjtbf/fSCzmqMt6l5tI8dn7ogAwTkva73QYKVDuiWCITL8If+HZH8AVIWSG8tjb/xg3ZkpZYt4TtY0UhFfJacvac0=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(10070799003)(366016)(23010399003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?yAKQkZQ1eLw+pwQ7aU6NY/XQXkJ0HI7eQRRRiQT9whrxWInHGJ22NY846eeI?=
 =?us-ascii?Q?eRitMinxN12q9rm6F8GCirwZgVfH0uvUg+qE9ti3n77DqLdMnHvXGYijnZ6r?=
 =?us-ascii?Q?UyKexAE2LFUgvg9r5R6kvUAhrRscSzqfTnjapROibS/8Oal00gCIr5b82xEK?=
 =?us-ascii?Q?2eJ5zpHPy7mmci4Wmh0YPpxJOFDim/qBWHOu1lFN0ULMnbOwJyGvFsaS22U6?=
 =?us-ascii?Q?yp6V3s5OjwtaQ6xaNqyN9jU263kFGrxFg5QHr4en5plTYQdlbn+6cav8oVCK?=
 =?us-ascii?Q?bYvDTuoKYPRTqNQQuQqTN8es1C6z6Ny9G/XVK5TXEczhgL4SH61aXP1J78JS?=
 =?us-ascii?Q?PXw+7kaOgkj8I1vCKzLlm/JWR8U35h+8TTPyeWriBKiROXVc4L06dzazHnXZ?=
 =?us-ascii?Q?utJ1559HR5eW4q892PonyUdK9lIUTdFq4jc16gUiWgqR+ubLPAJdZaJJb8Qc?=
 =?us-ascii?Q?PaOsCwchgeKqARtvckNoA+Z/BE8chkyo9kXvzDtx0IXAAsaxJcxsBNbEQRlq?=
 =?us-ascii?Q?9k7iDmyMM3e/5LEtPh7h3Mh4Vj/6zFWlbUtvrleD9gqkO7QXCitwzn2Mj2Ut?=
 =?us-ascii?Q?EjCmSYOWDIYyrIhwNm/aUJNebpfIEcxT5XqFeSyZ3mujQWJep8AD+voQegcX?=
 =?us-ascii?Q?vLgRLobY9JUpJPBco/pAH0f2HE6xPzmM5HAR3SaquQvL75Ca3gWssYGFqKds?=
 =?us-ascii?Q?5Oq6X9oXoZqCwSFViUXDAxO+WN9KwDW9tHp1w5DWXiGSRGpalp5tQxxd0hp4?=
 =?us-ascii?Q?QGJrC99yzNEdck2Iz3jChJuC+IU5y197yD2OoEXasFv0UbmsY9tdL1LpmwYC?=
 =?us-ascii?Q?qyTdZYNhar8up98OYS26O7MzACg0JugLjD2NpPiHOzH6wse8PyOzW+c3MLYY?=
 =?us-ascii?Q?ZL8u1BrYZWwiRKi/LvoCeO5xgaRRa8G7bVQb4ckTqZcn9GZhfExaZgBn/mmc?=
 =?us-ascii?Q?1g4WmaiL19/8KunM+lV9jFMrtfckzTF+88lMbdAKgv491yVF/MLD+NmWWbGv?=
 =?us-ascii?Q?lXgU9Sqcio5wXL3+byKLncmPkcVKufNIe7GmJrQGRskI9yNZZbK9ENQe86kP?=
 =?us-ascii?Q?vpzX3OXUYLz9nlfyAryRDbffJ3GCDvnka7PzMc/Q5NeWPysdjziwg+HDMogF?=
 =?us-ascii?Q?99CMmvFwbgBY77anEg3jZvWv2kkI94l8AFTZ4jiTstBEoNYmkKUCzYU0f+c2?=
 =?us-ascii?Q?TV9/uVhLXrcDjqItQoM6zGbPTBkSILrHvFR7XohnxphiXWWUoWs8kL/iCdH2?=
 =?us-ascii?Q?J09bCfPsWlcN5l25EcuyzpLkQCMz9iUlJ9vXtV0U4tkNzhqk7GFCMnrrUxKK?=
 =?us-ascii?Q?veIfL1EE7Ns+zPwDo2V7deAhANa0z2q6H623VBJOvsZ9BYzLhqxHWASHlpbd?=
 =?us-ascii?Q?2ZVSHDMh45w+HjKlHGrXq1D8MfRnVdKFZkFm336bH3KMnFkvFTPFQqkvSdk0?=
 =?us-ascii?Q?0As1HAjs0A18BUlc7qf/xISMhb6C1DG1zaEQxcsnjZK8GIonHDQ/Ujj0JaI1?=
 =?us-ascii?Q?FUTtJ0v937WLgrAE/lBCeK6sQoowDOw4u86nE5RD6JysOvlQtBQjMCtU1PU9?=
 =?us-ascii?Q?6o/8dfPzUKeN/HrNg0akvWsg9+ZzzFWwOGrLpyd1j81BYm2Kt+i4ibmQv8/p?=
 =?us-ascii?Q?hwzUGIGI/JTxAZUDLfZgHTmWeD2ZtCSuiWFXN9vImP2SpKIDdJJQDHnymVyc?=
 =?us-ascii?Q?nlHAGZaTuFkisomeQLVCQcqXTCkUFW1Lq5Rcg6Ura0mnS80rRY6WoJoSIGWE?=
 =?us-ascii?Q?MVTrUcWfvpU4Rh7OIk6OIiVSWftLkZrAWOCXn83k2zC2jK87QOORxPFsbWRy?=
X-MS-Exchange-AntiSpam-MessageData-1: 6CzIbC5PvMnkFmuG26wcDThzscpvF3u0p24=
X-Exchange-RoutingPolicyChecked:
	SfrYnCpdxD/+o8C+I/FtD8s2MafJegYkRLTEk7u/L5Jkg5JXBVmVrLH/S1DUVk327bJtt/lJvrEByH6fGq1mObqzweObY04vZEt/zZx1AxloxmCv+dJlIxn+5/lV9T0XruyGb87b98/c3gRnSicrbKt9y3fNvduFLuguJaG1dtFqIoK4EKWQ1k8BzwvOBN8wbEbf0v1C20cSIACSXbKZ5sPnnJzM8Otds6Qk8hpQQuKBxul3nwSEo5LVb0LiWOM9HAKfqDUPM+S4P9RS4gELU27uW1UhCPz17eiSr+jgOvzjX2Oer7nsNI4HKKPJKrDCX3435FP9dyECGQ3vGbH1vA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	+SnHa/3a8SntKtzrAdKvIiSACb+jW51XbKN8TYiNp2IHTsPOneN3RsmtAK4dxIgX1mvxOQMBhNdgiqwPIstjVjkBkMUCijuOGla78a2IG5qD0S0wKP6OF06phItXOrU6MIZihQqbRVz/4pis4O7kXnvmV7DB1OFJH1a2/4tbZnpwA6fYk7JMwGOyjNYiTHw/oGhUqb1Ki6yoL44MV9LDQOFIW/MsKSv+jiuOjDCMlbAfFOMKD3/KzRAsPdUTrRy2+K2L+uU8JsOdLXC1blj9AemcCruVLxvcLNLd9OCchEwy4q/jjpz8zyIg1lhWO2+H0POyPlZH/aIawyPWIfXISvVbpJxSGWk7f181JpSC27hV/98GYV+/NK5/ibwiQXWknEPrmqA1s2S2jaDBy0RFCwaBW0xx5jW6YAwMbSslaRCzugDIfh+CfY5b3jMKCVNlOUt4uwzpEQdBAhdmg1lFHM1jTMcIdgj8e5MEsZENsGNF3k0DVV7nJzTExLbblnjIk9fFtzuV1Lopg1XpdmFBP7erZWkV9A5l4QsILtcDYweDOUQnm1FHooseSlb4VzPedR5b+KN1mum/zYFl9K3G5JX2/2h0R7oSGbvwCC76en49dGEkOYM2DpzcvZUxtKlw
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29b986a6-42d4-4451-157f-08df4ed09ac1
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:56:36.7226
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WV3C9Sqer1FxhjF2cGRBW5bPSa3BcK2kvk35Ql/Vmc80OY/to6rtJuG4nS0ieikD/ZcZmkVAaCSavG/sgAFU2VPI453tVv0oy5/TIMmRWSE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR04MB820133

Add a helper to finish a zone with BLKFINISHZONE and update the cached
zone state, the counterpart of btrfs_reset_dev_zone().

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 kernel-shared/zoned.c | 19 +++++++++++++++++++
 kernel-shared/zoned.h |  1 +
 2 files changed, 20 insertions(+)

diff --git a/kernel-shared/zoned.c b/kernel-shared/zoned.c
index a06abdea..48313ccc 100644
--- a/kernel-shared/zoned.c
+++ b/kernel-shared/zoned.c
@@ -329,6 +329,25 @@ int btrfs_reset_dev_zone(int fd, struct blk_zone *zone)
 	return 0;
 }
 
+int btrfs_finish_dev_zone(int fd, struct blk_zone *zone)
+{
+	struct blk_zone_range range;
+
+	if (zone->type == BLK_ZONE_TYPE_CONVENTIONAL)
+		return 0;
+
+	range.sector = zone->start;
+	range.nr_sectors = zone->len;
+
+	if (ioctl(fd, BLKFINISHZONE, &range) < 0)
+		return -errno;
+
+	zone->cond = BLK_ZONE_COND_FULL;
+	zone->wp = zone->start + zone->len;
+
+	return 0;
+}
+
 static int report_zones(int fd, const char *file,
 			struct btrfs_zoned_device_info *zinfo)
 {
diff --git a/kernel-shared/zoned.h b/kernel-shared/zoned.h
index 7dd86e4c..363ef4a7 100644
--- a/kernel-shared/zoned.h
+++ b/kernel-shared/zoned.h
@@ -158,6 +158,7 @@ static inline bool btrfs_dev_is_empty_zone(struct btrfs_device *device, u64 pos)
 
 bool zoned_profile_supported(u64 map_type, bool rst);
 int btrfs_reset_dev_zone(int fd, struct blk_zone *zone);
+int btrfs_finish_dev_zone(int fd, struct blk_zone *zone);
 u64 btrfs_find_allocatable_zones(struct btrfs_device *device, u64 hole_start,
 				 u64 hole_end, u64 num_bytes);
 int btrfs_load_block_group_zone_info(struct btrfs_fs_info *fs_info,
-- 
2.56.1

