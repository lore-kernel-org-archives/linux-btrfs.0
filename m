Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540124;
	b=GehyAGfR+HdKBhscXdx+JzGrN55lPqTG6irtem3sRNJCObhox+AFIyrnDFNfLiESHAyD
	 7JmVWzYoqce83pJL5MgRPf+UsFFVWZEULszlsWfTra4VeLDUAIQH6WLka7QBBEMne61Vr
	 jIdKVVV8NyNCEGF06Hg4ukZhw/5E6dVTnAkKZqkwGgh+ukETrSZwmVr3PKN1Pv897KmfE
	 +kbJ7Vk8vr4PFUCo8CHjHSq4l9g1Y9l52DZgJLFxRvlsjD0K+KdjWY1t6nVrxRUN+407r
	 JLCZik7rax1FNesvoEUapBYd/fNkFbeHnN4WNXdtfd5Tdazdo/x/DGismrg0zd7X7Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540124;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=XAwilQLLcC7QRc2/afM5cMWw/J3xSfp/sExpSNJw6Kg=;
	b=l/tdaitkHoFAm+vJR6EXyIgCGUTpnT5dlgAIMo3tezhoY+0CfXVySpFAuIhxTHN/6SHx
	 8WwsCnHOvb+LsG4bvpDCdSIZYKwW3tcnbMGfoAj6pwzbjLp4U38y0Eq3tKJ7XC27d0/9a
	 re5WA8XD1r7sqprAksCgwVK2oy9SgY+hasZ+LvfYp9L3XVVp8PgkGB4n+zm7mgw0hNNiq
	 rdgSxXnpFtKZweVNOB1Y6ZB6UqGbeV15txzSrbGSYI/ItjF1zcVO2JBXETacZCiibou/n
	 MrhhjDbIdCL+B3FGWxAl8PPDQCmU4kzbuwN+O+CQAC7/HHwW1SOcVTVnDaRqpsp2iug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tG5NjuKm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.40
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012040.outbound.protection.outlook.com [52.101.48.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B2E606A31D;
	Thu, 17 Dec 2026 20:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tG5NjuKm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mKRCh+zv7nYbhYhxdNVDBqjkZmINr5qfIk9Na8FsUsrsSf9eR7tkfanKMbq9K/k8LXSVmMyM0nMqDlCGx7t8miV5mxffhx8TtcR/qcTImJsHjbWQXi1uDF5OTRSDxqxFtzTS/3DsURHyUZEuBqQlRiNHsgXkCe/eSaFKAtQymb90c0imCT16ie/+FLBam/JOhQ6fIH3vIj62Io6M8OJRCJfBsAi/gG0LeDHo51J7KUZFnZHNyCU418fH00Ontedv/JtC3wkOchQDEmUokXFD5A5Dk+x0Pa61r10Z9vASMzDsb2dSxdTMLKaR+RoJTvwze+2gOKq9nLSWGNjByTDCoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XAwilQLLcC7QRc2/afM5cMWw/J3xSfp/sExpSNJw6Kg=;
 b=rQN+M2iV0Yiitr3pW1IXcCXznE2sRJnvtBQ9yJQgtL8tJJNvNMr4F5JSXLTfICoOhHAL8MyAOb9NnijKKqPRBIuu2qbfwM3ugRwDIyDA/zCZrLnFhgenlb99NabMc1pYnOezBGjJQSaC1dyFgzemjWCpw+r5PLdCcjyfVJl14zdA2gqnUAkU+YVd/kWe261DCqERlnnr70qWFo1ped/QQd+cxiHlCQwsbOg1Sd8o23CGpB+Ur4c3ojFfIFr5plfrZUFmtcesuS8Jj7KBhM7/Ss//Bu6pg9+roE8hJsdIIQhv70gqnUwPnnTAaBSvY5mGIHw6M5n2u+UDeuGX/Rs6ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XAwilQLLcC7QRc2/afM5cMWw/J3xSfp/sExpSNJw6Kg=;
 b=tG5NjuKmr8foS3QHo3Rg4JSaIcC4dz6fWJsACjp1NrEzwLhqm8WMJmcMTVmp0N9ZoX7eK6BJ+gkceT9bBK+y+soWF1nTySrhSqGMRDqO1iOwzoPV9OjOfd7cmCv97mWIcxTggixzBwlNdHhHxvrxRqmKXH1X7B8Wkd9XIDTEHxVhcRWJQI5ZbgcTE81pE6rtmWFjQpHM9JOS/fKvTKB8EyVYiUAOCCDMl7nd70vLOan6IIQLujeDfsWcz9smTJywzWsd0aZ++abdr0pf7ZmXidFToq2gr3Tgo7U+XmT6VgTHeqMDUF1by3kSr1tkmOhtYdKi/LahFjvsvCqfzVoc/g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA0PR12MB4431.namprd12.prod.outlook.com (2603:10b6:806:95::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 20:41:57 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:41:57 +0000
From: Zi Yan <ziy@nvidia.com>
To: YinFengwei <fengwei_yin@linux.alibaba.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org, Phillip Lougher <phillip@squashfs.org.uk>,
 Pratyush Yadav <pratyush@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
Date: Thu, 17 Dec 2026 15:41:53 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <389047F8-BAF4-4C7C-8EA5-B9EEC1D6D5F1@nvidia.com>
In-Reply-To: <ayOno1uFQGmStsxV@U-V2QX163P-2032.local>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <ayOno1uFQGmStsxV@U-V2QX163P-2032.local>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-MS-Reactions: disallow
X-ClientProxiedBy: LV3P220CA0031.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:2c7::18) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA0PR12MB4431:EE_
X-MS-Office365-Filtering-Correlation-Id: b8b62382-6640-4dee-0d14-08df5c7e3132
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|4143699003|56012099006|11063799006|22082099003|18002099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ynqQcpIIiA0+u/NKljc2gwJqkRvYCcNXp2cTUpP3SkF3sBQsB9cqz1OiaXr4Olzt9BeijgOe4OAWWnH7+2MjrDyJyrdRdfLq6LzFG5aiOIeETGZoij7x00GQcDh2s1ScXlBkDIlCjiKUxkT/+AYAlIf54/gx2+vFOwVuYTfOHm8hcVBTaen/obYQjJ88/oKF1L85VnSjbWE+1Ek9EePU+hyy1ewxqwRI3sBDo8Z4uBPvv8PgF0mLxDuXIhmV4FfFGGbgRfSo8A3OUbkTMS7+9wP8MEBP0nxCo524dtnPkmLINC+tKT8JoPZpuC8LIon01ZCKeNzhjwpM8weqLoHSW5XKQVMNRar9AXE0Fn/gAqHUHUz3C4BVOgxR2EVapdbGPh7KpBM4weURaVFPa76+/cav1CjLcm/gth4fbdyHzlJS2gDxt2mI5UV3Mb0RK4ZvLBU1phoSSIrbP+aBLqfMAaGllUoAoRkMipvWFv7dODvw5YixajfvlEGE76pnTU012sIfPE3CXOmO9l8LJjSDnv+J4rcnDZPj6ggGTYNvgiCPNC8muAI64/Hftm5X/mRcgzIsQCxksouG6Z6iTpIPxOlBSpFy2gatGfclB2AZB3eeYzEn2z2vsjkDFCAWB+HPJv9ZAEiwe2RSAIPUcBJInb8Suyz5euifFUuq1IZSk/I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Uy8wazlXa2kwNEI2QmZBK3Z4VHJQNjBBSUpLTUVWVVlpb3R2ZE9hUkZLSUg2?=
 =?utf-8?B?OGV4bEx2aWhia2dWMUZkZEd3TEpoQjFsK1QvWmE1d0JrTXhkaXU1N0M1RVFZ?=
 =?utf-8?B?KzBEUWIrVFpDQitWTWhCTm1PK1Q4QjV0MWxMRVV0amxBUGZQcEUwdTcwdzBD?=
 =?utf-8?B?UGZYdE1YdlFmME0xcHZmT1VyOGE5REhUZ0MyUTlHTkVEZ0hsejRhR2NZdnZp?=
 =?utf-8?B?eTBrUXVac2gxTlFxRDliSW5NWjBMSDBYcis4RVhPR0ErcWZUS1RJVFdjL1dD?=
 =?utf-8?B?NEc4RmdsT2YrZHpqMGFnYXcwcVB5MlR6eW5jNW9UdkdKcGhrcGo4NFV5czh3?=
 =?utf-8?B?WlI0TXQvNVpZMi82c2t6ZmJmdTM2cy9Id3NqOWgxNFJaUkJCM0JRZ0tuaEh5?=
 =?utf-8?B?VXVKNitvWmFQdmVQeEp4R3IrZkJsQXdnTmFYSVU2dkJsNmhRdzV2V3Ric24v?=
 =?utf-8?B?dGQyMjNvN0FtZkxnUHRyTXByQUxncnZVZ25lMVNPVUpWZHJJTHordytkbWVF?=
 =?utf-8?B?OTZ5Y2tDUG9KcEE3MVBQeFNBRFBNK1JIdFYwWUZkQUxicDB2b3IrVGNMV1lS?=
 =?utf-8?B?bktrQ2o1TzkzSVUyMDUrT0dKcVdDRk03cmRDQ2RXa3RGSm50eW13WVBxUytS?=
 =?utf-8?B?eHlPSWU5OEVacDZkSEk3eWxOUkdmNmdGZFAwcUxRRXNUaUF5Q1c1N3hmTkRy?=
 =?utf-8?B?MzRKZ1Q2Z0x5NTFVQmVKdzBybTdvVllBelp2RnBPQXdSajFuT3hpbDdWQUNj?=
 =?utf-8?B?azc2MEZDY0s5Nkdqd1NiQWJpa1oxbEJHd2FCcVN5L1p6b2xBZkxxVytLSDNG?=
 =?utf-8?B?Z0hTNnRSQ1VnYmlCUWZQZCsxelRGQm1UMEM0THJ2Zk1SaFdTa3hxTDNmRFhW?=
 =?utf-8?B?NGw2MVJscWI3LzdpZE9pZUxNZnF3dVdDMk1zL1dJMFZPOHBnYVFUOHErUzJS?=
 =?utf-8?B?czBUL3VlR1ZCQzRIV2pVamwzWmJ4a00zS2dnZHJKSkhTUjBkYkdzT2xwNUds?=
 =?utf-8?B?R1NJT2hhY29LdUZQelQ1TmlvZjFvZ2pWeW9aQXBmYVlFUHJYVGxhemhMdDV4?=
 =?utf-8?B?U2hnRThFMnNSanppN3dIM0xFa1c1SHU4OFNlSE5jcEhaYVFYRVNqc2dNVXRN?=
 =?utf-8?B?NDdUTE8yd0E4U1laRGlPdmpIcGRhUlc3U2Fpa0lpNy9jSEUvR2daVTVtQWtU?=
 =?utf-8?B?TXdtT1NnTElxd1RQT2JVSnNVVGYyYlNhWDh2U2lWMnVWU1pObHV3MHFMZlY2?=
 =?utf-8?B?SlZBTnljRGpnYjlwalpSZlg0cnY1NjJ2T2QvZGhMaFFSY2hrUmJ4UmVyY0Vy?=
 =?utf-8?B?ZzFlV3h1YXViK2k4U0FjZ1Q3VWRia0VVN3JCN1VaVW9LeTdLbEVlYjJsNndY?=
 =?utf-8?B?YVdVaDJrZHJYR01XZVZUWkhDZVdtcVE3SWtwbDFZUzBYZmlDbFhnczdIYjZo?=
 =?utf-8?B?RXZYQlY3cVBibzI4NzRHRGZuWGZxSGNFN0tMTGdUZE5iNFJCVldBdUFqRVRO?=
 =?utf-8?B?UEV5SlB3dWtvb2pIc1pUUXVRTDZiaWNETGNyMW56ZGtBWHJQYTBWdm1xd1NW?=
 =?utf-8?B?d293TSsvdmFWYklCMUFTVWx3OGhvdjVabS83WGFCWEpXLzRFakw1UkJDQWNj?=
 =?utf-8?B?SjcvNE8yZzgwT0ZTdldYNytwbjFxQVZ1VDJSSmRYZTN5V3JaZVVvdnlFMk5v?=
 =?utf-8?B?ODM2ZmFxcjBpMERVMTNacTViaG5zVXM4SjFCSmpidFdVZ3ZUb3ZhMmJSQ2Ix?=
 =?utf-8?B?b2RQOTdlMVVCcWNacGY2M21jSVFaVFNDNTc1aThuTmJ1dU9ZZjlDQUpFT3pQ?=
 =?utf-8?B?ZmFlK2xTdG5ITmh6M3J4blMvbk9zR0FkTmY1NjBsQ3FHVndVWXgvMFNuWnEr?=
 =?utf-8?B?RFFWY0l2OUJRSjU0OHJONnBVWVkzRDNFQ0d0VlFMTk1kbTJ5YVBaMW82WmhQ?=
 =?utf-8?B?N3FtRm5NYVdOQnlKTzdsRjdIL1V1U3FkZFdKZHgyelhIdGR4dWJsSmRlREJM?=
 =?utf-8?B?OUw5b1IrUnY0RGFneHhzczRsMmxuMHBYdXltMDMvMU1wY3RTOE9xZVIzU0k2?=
 =?utf-8?B?OFJzYTFNcWRVTDduWlBFNkNKMjh4U3A2SFkzWis5MGRueEpzMHFNZ2hSbzFT?=
 =?utf-8?B?amQraGw3R3lMbU04UUZFR0dZNTFmYWpjdXoya0dmYmRlcnZKODZVUEpkZXZi?=
 =?utf-8?B?ZVQzMUxqMEk1Tyt2azFvMy9MY1dTLzVJekFqZFpWSW1zWVRHdjZHMUtkT3NL?=
 =?utf-8?B?MWx2RjdtYklRbG93TTFrcVRjUEE2Z2hvT1JDSm84VmVqYW9zeTB0ckxQbFkz?=
 =?utf-8?Q?xDGW96PbkKG35gvKAc?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8b62382-6640-4dee-0d14-08df5c7e3132
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:41:57.2764
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v2INQ0eEr8ThpJ2aPWuAbrkrWvl7m4egzDyxYT5usYTz8glMIXYPAYF5/3PYyPYo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4431

On 17 Dec 2026, at 4:13, YinFengwei wrote:

> Hi,
>
> On Wed, Dec 16, 2026 at 03:02:51PM -0500, Zi Yan wrote:
>> This series uses the PG_folio page flag (reserved by commit b26c65bedbff4
>> "mm/page-flags: remove PG_private") to identify pages belonging to
>> non-hugetlb rmappable folios, and stops calling into rmap for user-mapped
>> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
>> remap_vmalloc_range*(), or driver ->fault(), and vDSO).
>
> For pages inserted via vm_insert_page(), memory_failure() can locate the mapping
> task through rmap. Why are these pages being filtered out here? Thanks.

Only non-folio pages are filtered and these pages do not interact with
rmap in current code. memory_failure()’s functionality is not affected
by this patchset.


Best Regards,
Yan, Zi
