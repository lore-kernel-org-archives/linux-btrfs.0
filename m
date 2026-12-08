Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796725131;
	b=FnFCpIYFxX2k+vjnK9mODTLereQN4LY7sVdCAxvodX/yEvGYo283g/bYwgyq8/6OwROQ
	 GEadCKP5YVh7bx0tuskY1FpqR/t5JUa+Mfj/xNjP2Kg7g1BYwXPGNnEf5ZYa63d2wCem1
	 I+ZakcU+uTNT5ZQGMYIWy9kpNjt496A/MVp63WDr9uN4efyMaEItgE9Fajty/n8a+emio
	 kAtQA0xSxDhVf8nDElZdtQDLdG1bvgcSe7AR/zZfQvQPvn6mO+T8Mjzf0zks8nLP4pQ5k
	 HnvpYmGByARqYlhDhWtPermmRZLne4kVWZ5MaA/wUG6SajP1odnIeaIPm25OszV75Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725131;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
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
	bh=Eb2NRPArV2roDcC80MvSvWS5CvLWSPdJVJcsQ7YKRaM=;
	b=ykReKpwKYbTt7J8p06+jgUPSRyxd1y5AvAXfLSkjEhHl3i39Hq2BrYU+14dq3evd3SZ+
	 K0wDuMa6Oc6bMtYm4z/bxl8GVc39GgikJ51jBtjRdj6sHf/hG4dRL5TcYqCzLBMEUTUZq
	 I/6llJ2rEdLPWKRJDmBDIusTaaDd45cAztaS+EXEtc5RzV9tGbn8aoEfP9LLiHX5Ws2Kg
	 M0Gpukb58sb5YozIbKbLPhFT61+skr9c0JtcSPQRthxW3k8d2giuCXy+NcJwavtI0G/9F
	 U70nMI2BRXqV540+OnmD0CQDrItNzsmHMfQL58Ws7QN6rkzMj90iBiwqziYoqmEHKRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=rDLYf0lN;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IRM355Ll;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70717606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 10:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70717606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=rDLYf0lN;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=IRM355Ll
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796725130; x=1828261130;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=YRr3vXEYQ1K58NadcTkuH4wNG85+gmbaqhnVylBarLI=;
  b=rDLYf0lNrQ2PBjdRsdgA+QLEdxz1phk7tN1aZwQclkF8rmeE0ICI/LEB
   wwshvUpcrt45Rp9jEnON+KkKKC7U9Cn5lprZzt9TsHXou3o+xJKtapwCw
   TnD1LSFvtQSs5rqkj0iMPRX2Zi69VAT/j9y0iNgDJTUnIcEyTzbH8xh6F
   tTaX9POca4ocGacV/STSinXULYxT4gRXQPrNuBbzn4L9Opm+6/LqPnvEv
   0/nHJLuCY04H2jrqCnHntPYG8iVkCMC9Qz3OWqxsNjDg3OQsrZxaHHM00
   BSUw0SViLuMOyBGQA/ht1kr0uvEgZqW4ahagFTheTVpnppqiKklYERuTE
   A==;
X-CSE-ConnectionGUID: /RZxgkFjR2qCEt46yeLxBg==
X-CSE-MsgGUID: csqWUMEKROaEy6vjvY3x/w==
X-IronPort-AV: E=Sophos;i="6.29,85,1794844800"; 
   d="scan'208";a="161785445"
Received: from mail-southcentralusazon11012040.outbound.protection.outlook.com (HELO SN4PR2101CU001.outbound.protection.outlook.com) ([40.93.195.40])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 08 Dec 2026 18:18:49 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qmYulbdmtli0TTcm/E14/PokCcJ7Rc0z4RFXNVF2vhMwAr01u4KFFQKu/3m2UedhdxIRHaTLYtRpVW+lf0V74P1UQT1sGETauJOU23iSOVxo8KaGtQ9gK9evBAPUehuIV2zCagr+1BVDC8zRmX4wVoSJm2v10M8vCYvomb8faH1+9KRYNB3iDssUNDsjVpT2J4CQxHNtty5QRi/VJdOpYm1pNlJqlD9vjpp5POVeVMaIUToRiMpUuC/VzsF44Fer//Lds3aWqk6b9FKjNQkJaQqCYhgXxhgdDoHKkb3+Jtuaj47Srv9dMBxq96dehrBOUJ55yWeTPvFL+TP1w60dwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Eb2NRPArV2roDcC80MvSvWS5CvLWSPdJVJcsQ7YKRaM=;
 b=swP7O68EPvvQ1UtlNRlC/IDYtuM7u2sV52VTjNGwZabU4eRQI3WJP+dfgdNO0iFK3+gcYYO7Ii3iYp6Y5gxdD8Ux9/1R8Zzw+4dbqLWsDwowZxXYxHq7Esz8DgD5ZttzhgJHso8Eeq1afmUGP1a8r4y3BPQUCIo105rvZblh1wIMskKwWHGN0VD0nFl60sV/11nQUyUGn3AegL4iQ/ECB78FOd/7qJczmXW65TZrNFAwi+KnAGdNpPDCBCdkhCu7RPCJa/LiriownjMYoptpr/atVAjX+1KGNukTRJBuzHgqeNBl0qmI9buh/t2FZWsxhKUlGomv6EFxSdwbyjZKSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Eb2NRPArV2roDcC80MvSvWS5CvLWSPdJVJcsQ7YKRaM=;
 b=IRM355LlP3JhVaPoVcMJvjB/6V0J5BBfFxtcKjrrcNHWluewcmUNzWTe1vX8/9dTfMzfqirknYUNDPqGoGRxdIVVmpnYzgyU093Nr74X8UJtMyoMLxM19MzcG0BlrYeMrSvmIpSGXIuKxS7ldgOc2JCPSpHnnhWG/2+lUliufWs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from DS0PR04MB9439.namprd04.prod.outlook.com (2603:10b6:8:1fd::6) by
 DS3PR04MB993849.namprd04.prod.outlook.com (2603:10b6:8:604::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 8 Dec 2026 10:18:47 +0000
Received: from DS0PR04MB9439.namprd04.prod.outlook.com
 ([fe80::13c8:d439:54a3:c77]) by DS0PR04MB9439.namprd04.prod.outlook.com
 ([fe80::13c8:d439:54a3:c77%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 10:18:47 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	Boris Burkov <boris@bur.io>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Shin'ichiro Kawasaki <sinichiro.kawasaki@wdc.com>
Subject: [PATCH] btrfs: fix circular dependency between cleaner and delayed iputs
Date: Tue,  8 Dec 2026 11:17:23 +0100
Message-ID: <20261208101723.2979468-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0184.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a4::19) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR04MB9439:EE_|DS3PR04MB993849:EE_
X-MS-Office365-Filtering-Correlation-Id: cb0a8ea5-e2e6-4ac2-151d-08df5514807b
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|10070799003|19092799006|376014|18002099003|10067099003|261021121427099003|56012099006|261026121527099003|261021123027099003|261021135927099003|261022105027099003|261028144727099003|261026140227099003|261102123227099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
 MCyNNQTEHFoAP81E3+W+6okwEZFknXKxgD1BKujFWjEGQAt+lR4FzBKfw0jr9bmNlgObmp74fbhBtM2ERugFltVoYrTZkLbzGABidktT8lfrM6/DLFCyEUfnRxXi4tAZBCfA4YzCfz5kYDFckg8Kop56sVZf6Zp8ESiaVAO/MpL9DhwlQz4LfgOTqBb7qTpAv3arvPD8Pz1sKA9s3KE4lv+b6dLkmzjLXL0Yfruc6ZTZN9z2j4rIGvJrcRhryf3YBjckbaTuFn5RI4KoeJiGOD1kFVDFYPV97LKsj1SeNCjSH/DVEjLdiBHRTMg+3+LebxOulqFlQmq0RaZ6f7R9T2IhlN5UCUs/bCNgLDIkSZdjpo4fcxUekWQCEE6c015kHHTyK1TjM906jxN8YTLDAuY+u+nLcZVe7nPXV43aYq5aJv1f4hXQISbs4tF+t66mvUKxI/N9qLUpJMW6uafE/IaveXj9kOjfb0C1sgpsmaLBi7ZlV+PNRLE2OerLnslWoSmtVVKGBJ9VIJ+8AjlwG9Q1Re/wvADscRLRtN+hEpi6+QaOYwVa5LFxRZnWvaKjjFV2Aq8NwgNtKHeDaIdcMIvmGo18KsCqm5s3iJ63YYOLRLnTQnJKDgHMXtUIVu8wOk4F68B8vivRRvkIK/Ehd5BgwattCZpU+1EExl1F6lg=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR04MB9439.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(10070799003)(19092799006)(376014)(18002099003)(10067099003)(261021121427099003)(56012099006)(261026121527099003)(261021123027099003)(261021135927099003)(261022105027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261009223027099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?Hvup/luZhnsghGklcYRQj9o0uxEU78eNSjc2XbxXASr26nSAe0VRPnCyvlvZ?=
 =?us-ascii?Q?8GfXyW2ftw0ohpjHtEwJ0EDUCTjCwNdz/dxUvryvSOK8RVZwkv77rk8MAyfT?=
 =?us-ascii?Q?2DnmQ4tasCw0ghPx2OlhtjzpvOm4J6ulvjMVslJO5iP/SANHdk4FoQujXftM?=
 =?us-ascii?Q?Ow45RE5Af+iAhON5MTAl7m5P98JNUAxsog6cza2z7f7kblrzQtmjQO0Dccx2?=
 =?us-ascii?Q?GWyqJXsj6U0O7GnF+PbIO+z3SQHMC9eK3U6uKoIZwf8vVzVEN/qJ1xNB7Jl8?=
 =?us-ascii?Q?G1iix0KpmcFIKh7Z5GO19e15xSGcW7sQQLRwBKKCNSROIQmRjWkcqu5Voc69?=
 =?us-ascii?Q?mDGAhkF5TZN0gCI1EQWhVemInFwpj2QHX1O0iLl2q03DBSwJE79EURfAVK9L?=
 =?us-ascii?Q?2hYt0jFMBkwlZCtEI1XioeONUduSpw2eQxof/yJVVCQ7cdaCUCrGaXd5ByK8?=
 =?us-ascii?Q?0vP/gFdlwHWCuDVroh4vVWCcneXxZCvEKpfCTxm82s2ZhJpoRTz5K7b9lxJc?=
 =?us-ascii?Q?CqXPjl+84xcmIo6JcZrt+I2sue9oc4JIrsuKP6jDiWPnyCDyrALOn8gphd3d?=
 =?us-ascii?Q?vAgamXQVDd8d//jMcbwt5wDarmmsvqZb3L13j1uxV8FmV2locUTfg6jUvJvS?=
 =?us-ascii?Q?6UxLIoGvwLoiRTzBLR6RTPDRxE+4N3uEcxQkxI5WWzP6GGRkAN8BQOz5o7l+?=
 =?us-ascii?Q?fOS3WA2UXK1Rjk2OwuEsmJ/N97EBb/zFlvenkop678hWshzIUgHu7CYd7tjC?=
 =?us-ascii?Q?GQJbLNTFAyR4FAeUsSKS0rvgrhJRKyqz/MeQcK37vpuy72MbW1Ej92tJrZno?=
 =?us-ascii?Q?nh8o5dI4EjeuRdUBPOGf3YGo0WOFQa5NmqlwPqVPfcio0WYeElU61OZ3Ps4r?=
 =?us-ascii?Q?5fYuavnoQrcKft8bP2Id6cssytfclgr76QZ7WRdw0U4K5KIg6SF3FkSNBe0L?=
 =?us-ascii?Q?M3FFvVB+sWkaDtYtJSAe098oh/TbfztdEEFDa7be5m9c7ad/CR9z7p6bOwAY?=
 =?us-ascii?Q?68UELK3fyMIVhqXKSqEaJ7P+udg45Fb4OpCHHkXK3MWZ1AhNZDaeJMBqRtU6?=
 =?us-ascii?Q?UW4tH7HfLL+WWa10gqPo6bZgOykHwedmYG9FFCsT12nEBaXrR5MoU+7luCQM?=
 =?us-ascii?Q?lqWrzwk2MCQDTrYIYxEtrX10DM2iMfQL5dni3+3SY4dIxIeJqrtHpPZnL1A8?=
 =?us-ascii?Q?edjTwXzsfXUScz6HvRShYweynLxSXr8jQzuw7k091VwsQrpjJpmn54fzNs8b?=
 =?us-ascii?Q?nAvpHV9bFw5ZtJYqiGzv4d0xTBx1RtAowE3roAPkHgePa2n/B98d8cmjEyCl?=
 =?us-ascii?Q?2xD9YVpVnMNwVNVuqJ/Eoug4AKS0ODOisR+/+06PcxViLxz1YXErym94YlyV?=
 =?us-ascii?Q?TmbZsAnWV5RuTAndkKWiXFpkiuJJ8nejzageg7odQN70/7DmQGDbPCHiFA31?=
 =?us-ascii?Q?YpYMPq81/j1QByf7bLmud7D8Vd0p9qSCTUD1gQ/RCu0MZXYmJQNxgCaZhM0C?=
 =?us-ascii?Q?I65QH10n9iW0GL1ss9ZToIK/cyY9cV7o8x9mLhiahdQt3X8hn3zGMOj3IG+7?=
 =?us-ascii?Q?mf0S/A3TxnodiaTc3uZeuLZqsfLUKti74dztI3EHCMy6CXfA2op0HMY5HAET?=
 =?us-ascii?Q?lOVjsayMJ4lafxs1X4QnAq+6TdT9PLPD2OcBu47n9vBcysnWiFwz1b4vHGt3?=
 =?us-ascii?Q?Fiujw0EYgtsqmyqAxJhrazMaR7RBOSWOJ6gPStXrLJQpwhyMljV63hGhgZTn?=
 =?us-ascii?Q?p1tbBtMFST12ZtFcwbxnGYJp2ZGoBEY20ol1sHnziJf4VfjT8DKOutr0HiUd?=
X-MS-Exchange-AntiSpam-MessageData-1: K11Gav8NCOvUJdI+OS3YYKBcyEv8AFELNnk=
X-Exchange-RoutingPolicyChecked:
	f8lObLtVnJZru6DDvcmGMHg00VpuhO8rnHDKGBi40zI/ys+hSMklw1mvOeRial6/Lan8OLEIr8Ck9WJhEWAah9T99gw8FDmbtjBKZk8rIsp7yJQ1pLmw7QxKXCrGSiLxezKJgZH+W59gS6MGfYV+dXonMPUwhHArHe0sirMoSAL8ih5etubw/+A6PF7Gtle302cJCvTgVLPvOdrDyAldPyD7I+sGwZFa4/9MWwqv2HlqyJs+t2K0ud929mq/BC/BSin0QqvtUWaZIE35Wd2DNqu6fl4un9GWEJn9DMF9BiFFJF1fIPZKM7ucpHTJRvSKBkIQDktdKFc07VykAn5KKw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	G7Svx2lFDay5wYPk2zVj0pdSX8i85nWJwCX9lMfaS5OhEZgBk6XG6nfjYAd/qBoApWlzbp49VmnRPbFM3hb1V/nG9lYMEHBAA8GITfcMHZ1U4E0b2jhcLrFHkocQ56xjew+C+9y2TkqBHopUyBd9PwEA9w3ZH+8tXdK3c494879CG7VwEfYHpt8x7bHl3qy7t8u7sm35wTaSlvqNES1lpDmcJWTjapNUj5CP8b2xXYWLcaFAy6NsLpO+XxR8nHyKkAzsh3UwgYcggtwzy0gM3S8nQtdhwv0Sl29zNEwk2FP1wYF8r68HCyugS0wSPKQ4dsPXxcdf1qeGqHnBl+UGSW1MdaRy+pQiLU0pczb5d7GJl27vHZ1ZsOaiSOYCeXBRA74nwvqedjZmMfAbVA4CgS6VzJBwva81HgevnLXTSNSM/xjlhjzblDybECgWXj0Y2681Elm/w7LAVHrWSXyys2WuhyVCY9Hae/vomA6gNKQGTPBeKTpNo7A4M5/SaxJ/tGOI+JAjRnz26S/u8MQnVUBWIvCOwPTwWE8VcDAMlhsvg8QqFYFFQY5hyvg1HyLAAeWK8lySOOGiNnLYu6VXUHztISAgDuoLTjaAq/89ycxl2erjMG+HJeh4Es1EbKrZ
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb0a8ea5-e2e6-4ac2-151d-08df5514807b
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:18:47.6507
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /NoxiFfwg/Gm0SK2IBjSZbnAlkoK4nOCaYxQNgCKCMP3+p5lsEd9pPWraXAxrhYOpMYUM44EIhNcPlM6pNtejaPWtLhKtWEwPX/jTgBAvuI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR04MB993849

btrfs_wait_on_delayed_iputs() also waits for iputs queued after it
started waiting, but those iputs depend on the cleaner, which in case is
waiting for the delayed iputs, causing a circular dependency and thus a
hung task. This can be triggered i.e. by fstests generic/751.

Instead of only waiting for iputs that have already been queued when
entering btrfs_wait_on_delayed_iputs(), wait for the whole list to be
drained in btrfs_wait_on_delayed_iputs() to get the worker moving again
and free space.

Fixes: 0d9764f6d0fb ("btrfs: move reserve_metadata_bytes and supporting code to space-info.c")
Reported-by: Shin'ichiro Kawasaki <sinichiro.kawasaki@wdc.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 fs/btrfs/inode.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9f75a0bef4e4..fc5d8c697c02 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -3595,6 +3595,7 @@ void btrfs_add_delayed_iput(struct btrfs_inode *inode)
 	ASSERT(list_empty(&inode->delayed_iput));
 	list_add_tail(&inode->delayed_iput, &fs_info->delayed_iputs);
 	spin_unlock_irqrestore(&fs_info->delayed_iput_lock, flags);
+	cond_wake_up(&fs_info->delayed_iputs_wait);
 	if (!test_bit(BTRFS_FS_CLEANER_RUNNING, &fs_info->flags))
 		wake_up_process(fs_info->cleaner_kthread);
 }
@@ -3650,19 +3651,23 @@ void btrfs_run_delayed_iputs(struct btrfs_fs_info *fs_info)
  *
  * @fs_info:  the filesystem
  *
- * This will wait on any delayed iputs that are currently running with KILLABLE
- * set.  Once they are all done running we will return, unless we are killed in
- * which case we return EINTR. This helps in user operations like fallocate etc
- * that might get blocked on the iputs.
+ * This will wait on delayed iputs that are currently running with KILLABLE set.
+ * Delayed iputs queued in the meantime are run here, not left to the cleaner,
+ * which may itself wait for space reclaim done by the caller. Once all done
+ * return, unless we're killed. In this case return EINTR.
  *
  * Return EINTR if we were killed, 0 if nothing's pending
  */
 int btrfs_wait_on_delayed_iputs(struct btrfs_fs_info *fs_info)
 {
-	int ret = wait_event_killable(fs_info->delayed_iputs_wait,
-			atomic_read(&fs_info->nr_delayed_iputs) == 0);
-	if (ret)
-		return -EINTR;
+	while (atomic_read(&fs_info->nr_delayed_iputs)) {
+		btrfs_run_delayed_iputs(fs_info);
+		if (wait_event_killable(fs_info->delayed_iputs_wait,
+					!atomic_read(&fs_info->nr_delayed_iputs) ||
+					!list_empty_careful(&fs_info->delayed_iputs)))
+			return -EINTR;
+	}
+
 	return 0;
 }
 
-- 
2.56.1

