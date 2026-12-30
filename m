Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798644048;
	b=W2SmYgwrafs/ZQo2dlqwU7elurnOPZFXRuNHoZuR3daeO6XKn1kw907myR5hX8kAxtxg
	 naqxGHU9bk5Ma13g2fz1x5WqMCP8Y2JlRxnGOAO2bNMApadJ3Bmv+ZqWnbi49QaddrTAQ
	 RpeT+46JvqPkpAT3ugJuvrzpkjzGs+kqMN+wwG+5S+Bymz84ExyzpYOQld4Pu3Is3T3IR
	 2ofhw1LWs5y07NcAxC8ksU/E9M//HEZ0jXXrgVgZT4MaqYyIfCMo7B0Ynw3XPe+bRC0hL
	 qMNs8XKZbg17WzpOQBZYlX98uczH5BcmjRPWcByYaqTEUcudefaiiain/k3r5NPEdzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644048;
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
	bh=guEdgnbLbA6cNVdyBa1XA+HB3GP4YFshkEuX29HxTQY=;
	b=mZ0xTf7WrNzz9F7T9KwTK+ORqb2sozoedMRzqn8OsCfbGsEEUPhTMfCxCYvDvm/vcb/B
	 DRjEOjqxa0hzL6gGZAGsBTgQ7tyTEr5UllQUCGxYJcbCBmqsiULRk3Uj11zYGgAd2vVUv
	 9TgfxOOJT24YG5/+NiXHFUEgR4Xk7hZE4zMr3oqRFA4GcrSCRqlxJEFqKO0kERrjuEgFy
	 M4697dlc+PpC9BtgWp1EWsVHK2/wcAhgE3ARsuQpVZLFmEvDag+wVRKkuNq/mdWj9erNM
	 gDCrpPvGdV6oUz61CpGs+C/AQdkGn7IOeQasJe2kCASq0P3BF+4/pJ/PO0XJPExojew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KQ448wdx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.57
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012057.outbound.protection.outlook.com [40.107.209.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C855606A686;
	Wed, 30 Dec 2026 15:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C855606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KQ448wdx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uHL7ShlpM8uRZiEpcRiJGyesTu/7olm6bg3CdjKYw+HJm9ZUGzGtmdVf/SxCMnKCzOtzbNmgQzDlyY38Bvz87eh3OywoWQ/7u3jXZeXpQiTYVUxoulThGHDLGI6AU31TrgcKplBIGrOkbf3vzHZw2s7HYJgTFM4B6aXvusPSFQs0hT/cnmmhRMidyB/PyXZdqcc1hoDWWhZqu14S78G1k8Qy+F/eyxLeiP66eOZ49mVO8KRtAgVnuXhyW3RmkJfZk/n/hwBQdkjnjX59qB5tFeDxit8yc8XS5tJBkPdvGsaAoztFY8S+bbQmCQno1SqHDrkhsskUxX6o0LjE+ndhvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=guEdgnbLbA6cNVdyBa1XA+HB3GP4YFshkEuX29HxTQY=;
 b=zLASSKjk9a8MBeN46opRyx6hhLxl2qjFBnWZSWZspTX6PifauyDh48Z140TJ09V58M54yxoNduHZMIme1XSD2USnx+esyxvsNqNxUTImj+COFgGF6dBodi3tC0NJInxCTGPAfXmc7jUc5aalqgNR2GYKFqlwkTl974PP4HNO1nfDKW8AZpFjGQx4z7wCC8p5G8Rw8CbQgLpZ/g3Kyhi5td2awgQkSFhjQen0w8o6uodaaEljZZalIlTZwiX4cW4jsE5caOTo3f722ezsWyi0dUaUNuFj8X0viqPmc+LhHH75INORrT3kFpwbFckh3UxijidbTAVhWXBTy7z3sC/kcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=guEdgnbLbA6cNVdyBa1XA+HB3GP4YFshkEuX29HxTQY=;
 b=KQ448wdxKbMKKj/EBXhfUfz1dAm1Qxy64V7m2NxRn82XhNEibz0YhfbCMMN0XNtxLJSMHd1IXEfFUSjq8mawPMw5jvUBdGDhsvsnsA9BG3tuUxhCGjFcz2rgtH2b0SNesrSv8SgPUg0XfcoxU5Msm6esWWigzFBeE8LOyW+AT0vv2fKiHqkoDBtZQ9Uvx/mwD5YG8zqmtgWYsLCZBOyLxMkHQ29uf/hK5oauIGPRceD4A4L8zEk1x21KFnQ18nGMRD/pvygJCBmRm1rBBgbxRpfC0xDl72B0dPoQef/x1i6Ao6rFkkMZDSDyckdNTEUTTWDm1dS18RVVzb91bgD3TA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS4PR12MB9633.namprd12.prod.outlook.com (2603:10b6:8:27f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 15:20:34 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 15:20:34 +0000
From: Zi Yan <ziy@nvidia.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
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
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios
 except hugetlb
Date: Wed, 30 Dec 2026 10:20:31 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <88605889-85A1-4F66-B13B-5FBB54CD22F9@nvidia.com>
In-Reply-To: <a2739dcb-4d32-4f48-b7f1-69d807807f8e@linux.dev>
References: <20261229180107.906818-1-usama.arif@linux.dev>
 <EE247620-6B5E-4419-A219-1EEB0A80AD0A@nvidia.com>
 <a2739dcb-4d32-4f48-b7f1-69d807807f8e@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1PR13CA0089.namprd13.prod.outlook.com
 (2603:10b6:208:2b8::34) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS4PR12MB9633:EE_
X-MS-Office365-Filtering-Correlation-Id: 1bdd15be-d91a-4fbf-f5a4-08df668872cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|261223233116899003|11063799006|56012099006|4143699003|6133799003|22082099003|18002099003|261021121427099003|261021123027099003|261021135927099003|261026140227099003|261028144727099003|261009223027099003|261026121527099003|261102123227099003|261022075727099003|261022105027099003|261022113327099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	33LegvDI1tnOgOvaI8K6lrEea+eThvDY9pCRGD5hjcNCgcA2PVCGWXQH13j8M4xfthEk2j6U+TjBgSnejxUojJYtnHe9V/+j3lnogQGVz1mnKU3bk9sco8fJ/4Aor4eNjd7HgMWWUPx5qxSKdbDt6qfgp0rkwVoPDskVkaSqCnzKwxWRDzohxFU99/ZthwE342q0VygWmVPMnxZo7XpDUbREqba4kh/QooI+3laO8DYtpS5dRARw2d0SMiKXzbEuocaUwplgYI2M0tdbmQUZL32mAm1oYEDPMf9RDiHHZoli4OvjaUfVpoZ+8/4UdUx/kwZO0J01vQ6vkK60SnoUtZRtrx/DrCe6xqaCWgT8aDSXpTfvekeUHHxBAFrMtd267fNPHE5+squ5QIqcUEgpFin+dUsAfGUMDyc61UeYA4e8QrM/Dw/AGJwgvUMwx2oIPNbP2/HHG0pYAmc00Vcm/yaZ9GyBW194A+NZe1NT9V0/emw5dby/iObq6TNqrCbm9aAxh8zj8U2STSBa/zP4PRc1H4JBtEsgtYnEjlsuSkPdNE7AAQ4M0h39E4vCwB7B1pv8h24CcOxVYwgmKFW44Thb3V+PniPrd/sAyVP6FJY30xU9103NEzvxNXZurMyFUSMg1hOy8Qt4G2HueC7/WA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(261223233116899003)(11063799006)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261021135927099003)(261026140227099003)(261028144727099003)(261009223027099003)(261026121527099003)(261102123227099003)(261022075727099003)(261022105027099003)(261022113327099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YXFiOHp1OXNndzZhdFNNR012V0hhNmJZUkxYR1JxcEh6Y0RSZFBkL3J5dzhK?=
 =?utf-8?B?Sm9QRW5OaTJ3V0FRUElMVWdHdXV2Y2gyZVl6Tks0TGVuR0dCM0hHcFk0Qm53?=
 =?utf-8?B?NTlnbFQvYSt5QW5PWnNadlRMa1ZvaHNPaWJaRTgyaENWekFRdGZSZGp4dmVQ?=
 =?utf-8?B?KzF2UE1UU1A3ZC80VSttMHBJSE82VUJQbnhMZ1FwS1g5TkU5b0I2YUpEbGJa?=
 =?utf-8?B?ZktEUEd3MU9ub2hleExaY254KzU4dzZ3bDZBL0dYSElBSDdKcUVmMzNmVnMx?=
 =?utf-8?B?L2dQTDR5cE1HdFZqSjU5TmV6Nk5LdjU4MXEzU09kQWp2VFhGYmM2VThBY1BZ?=
 =?utf-8?B?bHpFRTduSFRNTCtTWERhUi9qSDJkWkN3NGRFVWRDSW9JWU1qMWdwcDR6dHo2?=
 =?utf-8?B?VVczTVA2ek1tbjB0UktzWWxsT2N2UjkwYmxIU1JTNnBrTm9tbEhOSkR0eTho?=
 =?utf-8?B?UG42OHQrMm15enl5VjhZL05DTXc1YlVVbk1PSllUMHZjTmZmKzBOSk1UWERj?=
 =?utf-8?B?NjVkcThJUmpBNHFQci9COWlrRVJ4TDVBckFmbHRLVUNkSElMUndCcWRXVERt?=
 =?utf-8?B?U3U0Ymp2cFp4QTR6OGlpY3ZWaWNhSzBjQWpxMnZTeXFUUjg3MTEzaDdqWmlF?=
 =?utf-8?B?UVdrVkFJeVpHSFRTYnVvZFBmQ1c2MFVrZi90ZzU0eGkxTDUwZDBmSWZ4VzdT?=
 =?utf-8?B?VzBxSy9xbTBzQ3dXVjdoV2dIajV5TEVnK1FNU2luUVh5OTlnVUtvT0o3SzZy?=
 =?utf-8?B?VkVjRU9CUVdOSVFIdjdJWEk3K2JPZE5Fai9UQnYzbVNtWlFYSDgyZEF1NWJa?=
 =?utf-8?B?dkYzeVBZeXAwRnlmOWdUQko0UnIxQ3ZBSWttbFJyNnBFUGJCYm1NSlRoZzI0?=
 =?utf-8?B?bzcyakxIeFZ6MUFNdjVwTjZhMUtwZkZmbHZta1VqL085OUgvR1BNbklBQUNy?=
 =?utf-8?B?Q2FTUCtHaEZtM2dWSWxjMGJycGh4T1NkaEtHUEZvNHJQd3pQUFFhRWFmMUR6?=
 =?utf-8?B?QlhMdDhtUVdBNVYvZnllbUpzcHZkNHZaNkRzSnUxMGtUTENTVlh4TThQOGIz?=
 =?utf-8?B?ZGxZeDdxTGZRNC9ySHZ4QWdoamdZSWFzcEVZU0hTbWpmNnowektBdElpMVhV?=
 =?utf-8?B?Qm9yaTFDVG50ZW1YaGRBY0s1V2JTVTZ3SlVkV29wQ3NJZFNteVNobnBnckcy?=
 =?utf-8?B?K01XL2xoMUljNElkcktvMk1zenhjbmdJL1ZwVTRKbUI0d3laNm5yMnNDZTVl?=
 =?utf-8?B?bFhTdHpKMENpek1oK2xMa1l4NTI3enlvZHhBK09NcHFZalFhUW9mV2Rsa0xm?=
 =?utf-8?B?dWJzZ21DKzdXc0RzTGNHOTNXb3FiZkpSeDhCRnFwT0FNVjlQTlJKYnZiRnE3?=
 =?utf-8?B?WGJkVXArSVpZUUViNXB2TU1FQThnaGpKNXJOeG5sZ3Bta0F5SDFoa1ZGNU9V?=
 =?utf-8?B?bmk5bkVGZjB0TGxaRXNHaU81RWI5NEpSMmNpZGJSZld1QnU4QkJBenZRUHpp?=
 =?utf-8?B?Z3RJbmZKbmdudjFaOUtIZlBhdEtsSjkyU3N0YVA3emJUQU9kcEVxaS9JRlA0?=
 =?utf-8?B?ZXJZU0VYQkRLTkp4MnB4ZVE4TGFsZDdoelNMZWVSRGlHUHNRd0hjL3RSNDky?=
 =?utf-8?B?MGNxOVdPUFdSSlc1c3pHNTJVb004V1lBdlFVb24yRXVrckFXeGZTNG1VOWwz?=
 =?utf-8?B?ZjYvK0R5S25SSUx4RWRMaWFKRnJ0b2FaaGdzQlVEbEZ5ZWhMRk9BbG1pY0pR?=
 =?utf-8?B?c0xaSDZoYTdqSHB6T0hTUWZmWDJxSlpmU2xQQXlMcityVGEwbHVvekRSZFZV?=
 =?utf-8?B?RlhiYlF4aWlNZUdCUVpmV044citia3J3RmRreS9YLzRUbUVLUE5ZU1lHWFB4?=
 =?utf-8?B?T2RPQVhOU3ppRlpCTmQyVEh3OE1HalJORnZJWUVxUUR2YnpzMENscUZMNzBk?=
 =?utf-8?B?VlRsekdNdWovY0RlWmt1amFJcHBjT0dVc0R2RkkrVnhFZEF5cE01eS9rKzZI?=
 =?utf-8?B?QWE2Wlh6amN2Z0lyMlhLb2JVTUtVYnpoelRlWVZ4dEZZSDAzbWRjemdkQk5N?=
 =?utf-8?B?bUJqRzRkWlVwR1F5WWZydjFCUlBnNXJXVWtYaHFCVllVaDJWK0svMVJCTWdK?=
 =?utf-8?B?ZXZnQjBqVndZM3JpS3dkWnZDSzZobmR0bHZSb0VEUDJQRmF0bXdSODBnUXNV?=
 =?utf-8?B?QjBKVlB3RUtOUlpHRE1uTzRTZ21IL3luWHJKeHk5NWdZWTZueEx5NDkrbThX?=
 =?utf-8?B?SkxwM1NBUjZwRGY5QWtta2V5aHJPR1FLSDlLYUJCVXJObjU0blJNSWE4aUVF?=
 =?utf-8?Q?8xnkhgjQhHnWh2o37J?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bdd15be-d91a-4fbf-f5a4-08df668872cc
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 15:20:34.1107
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aQfqG3uh5hcVnSxjaEV0u3V/JGiTD2JFuWX/K9fqbtwfDRvfya37u/3y2lEg4sfw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9633

On 30 Dec 2026, at 8:46, Usama Arif wrote:

> On 29/12/2026 10:19, Zi Yan wrote:
>> On 29 Dec 2026, at 13:01, Usama Arif wrote:
>>
>>> On Wed, 16 Dec 2026 15:03:04 -0500 Zi Yan <ziy@nvidia.com> wrote:
>>>
>>>> PG_folio is used to mark every page of a rmappable folio, except huget=
lb
>>>> folios. hugetlb folios have their own rmap handling code, so PG_folio =
is
>>>> not set to keep the code separate from normal rmap code.
>>>>
>>>> For PG_folio accessors, only PageFolio() and __SetPageFolio() are adde=
d,
>>>> since PG_folio is only set at folio allocation/initialization time and
>>>> cleared via ->flags.f directly when the folio is freed to buddy. For f=
olio,
>>>> folio_test_rmappable() is added instead of folio_test_folio() to avoid
>>>> confusion.
>>>>
>>>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>>>> To: David Hildenbrand <david@kernel.org>
>>>> To: Zi Yan <ziy@nvidia.com>
>>>> To: Andrew Morton <akpm@linux-foundation.org>
>>>> Cc: "Liam R. Howlett" <liam@infradead.org>
>>>> Cc: Vlastimil Babka <vbabka@kernel.org>
>>>> Cc: Mike Rapoport <rppt@kernel.org>
>>>> Cc: Suren Baghdasaryan <surenb@google.com>
>>>> Cc: Michal Hocko <mhocko@suse.com>
>>>> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>>>> Cc: Nico Pache <nico.pache@linux.dev>
>>>> Cc: Ryan Roberts <ryan.roberts@arm.com>
>>>> Cc: Dev Jain <dev.jain@arm.com>
>>>> Cc: Barry Song <baohua@kernel.org>
>>>> Cc: Lance Yang <lance.yang@linux.dev>
>>>> Cc: Usama Arif <usama.arif@linux.dev>
>>>> Cc: Kiryl Shutsemau <kas@kernel.org>
>>>> Cc: linux-mm@kvack.org
>>>> Cc: linux-kernel@vger.kernel.org
>>>> ---
>>>>  include/linux/page-flags.h | 22 +++++++++++++++++++++-
>>>>  mm/huge_memory.c           |  1 +
>>>>  mm/internal.h              | 11 +++++++++--
>>>>  3 files changed, 31 insertions(+), 3 deletions(-)
>>>>
>>>> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
>>>> index 0da1f1ec2e230..0abc933fdb45b 100644
>>>> --- a/include/linux/page-flags.h
>>>> +++ b/include/linux/page-flags.h
>>>> @@ -101,7 +101,7 @@ enum pageflags {
>>>>  	PG_owner_2,		/* Owner use. If pagecache, fs may use */
>>>>  	PG_arch_1,
>>>>  	PG_reserved,
>>>> -	PG_folio,		/* Do not use: reserved for folio identification */
>>>> +	PG_folio,		/* Page belongs to an rmappable folio */
>>>>  	PG_private_2,		/* If pagecache, has fs aux data */
>>>>  	PG_reclaim,		/* To be reclaimed asap */
>>>>  	PG_swapbacked,		/* Page is backed by RAM/swap */
>>>> @@ -571,6 +571,26 @@ FOLIO_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>>  	__FOLIO_CLEAR_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>>  	__FOLIO_SET_FLAG(swapbacked, FOLIO_HEAD_PAGE)
>>>>
>>>> +/*
>>>> + * PG_folio is set on every page of a non-hugetlb rmappable folio at =
folio
>>>> + * allocation/initialization and cleared when freed to buddy allocato=
r.
>>>> + * hugetlb folios and zero folios (order-0 or huge) do not have it.
>>>> + */
>>>> +static __always_inline bool PageFolio(const struct page *page)
>>>> +{
>>>> +	return test_bit(PG_folio, &PF_ANY(page, 0)->flags.f);
>>>> +}
>>>> +
>>>> +static __always_inline void __SetPageFolio(struct page *page)
>>>> +{
>>>> +	__set_bit(PG_folio, &PF_ANY(page, 1)->flags.f);
>>>> +}
>>>> +
>>>> +static __always_inline bool folio_test_rmappable(const struct folio *=
folio)
>>>> +{
>>>> +	return test_bit(PG_folio, const_folio_flags(folio, FOLIO_HEAD_PAGE))=
;
>>>> +}
>>>> +
>>>>  /*
>>>>   * Private page markings that may be used by the filesystem that owns=
 the page
>>>>   * for its own purposes.
>>>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>>>> index 9bb4b7bb37ef8..dfa0ad8f524be 100644
>>>> --- a/mm/huge_memory.c
>>>> +++ b/mm/huge_memory.c
>>>> @@ -3861,6 +3861,7 @@ static void __split_folio_to_order(struct folio =
*folio, int old_order,
>>>>  		 */
>>>>  		new_flags.f |=3D data_race(folio->flags.f) &
>>>>  				((1L << PG_referenced) |
>>>> +				 (1L << PG_folio) |
>>>>  				 (1L << PG_swapbacked) |
>>>>  				 (1L << PG_swapcache) |
>>>>  				 (1L << PG_mlocked) |
>>>> diff --git a/mm/internal.h b/mm/internal.h
>>>> index 23c6b6d19b6af..eba5cff203763 100644
>>>> --- a/mm/internal.h
>>>> +++ b/mm/internal.h
>>>> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(=
struct page *page)
>>>>  {
>>>>  	struct folio *folio =3D (struct folio *)page;
>>>>
>>>> -	if (folio && folio_test_large(folio))
>>>> -		folio_set_large_rmappable(folio);
>>>> +	if (folio) {
>>>> +		int i;
>>>> +
>>>> +		for (i =3D 0; i < folio_nr_pages(folio); i++)
>>>> +			__SetPageFolio(folio_page(folio, i));
>>>
>>> Hello Zi!
>>>
>>> Do we need this on tail pages already? As far as I can see, the functio=
nal
>>
>> Yes. This paves the road to memdesc where each page=E2=80=99s memdesc wi=
ll have
>> the page=E2=80=99s type. For folios, pages within a folio will have a fo=
lio page
>> type (to be precise, willy=E2=80=99s memdesc has file folio and anon fol=
io and
>> hugetlb might be hugetlb folio).
>>
>> After this patchset, the plan is to make page_folio() to return NULL
>> for non-rmappable pages, so a per-page flag is needed.
>>
>>> checks all use folio_test_rmappable(), which only looks at the head pag=
e.
>>> Only the DEBUG_VM checks in patch 24 and dax_folio_init() itself test t=
ail
>>> pages. Could marking just the head avoid the +47% on unzeroed order-9
>>> alloc+put, and the second set of vmemmap templates in patch 16?
>>
>> This is the performance cost of the folio page identification,
>> but in reality, I am not sure when a folio will be allocated without zer=
oing.
>> So the cost might not be visible.
>>
>
> Page cache readahead, khugepaged and THP migration all do, although the I=
/O
> or the copy probably hides most of it (I havent measured).

Got it.

>
>> If you have a better idea on how to reduce the overhead and keep the per=
-page
>> identification, I would love to incorporate it into the patchset.
>
>
> The prep_compound_tail() idea from your cover letter works well. I tried =
it
> with a new ALLOC_ flag passed from the folio allocators to prep_new_page(=
),
> diff below. Allocating an order-9 folio without zeroing (batches of 128, =
in a
> VM) takes 578 ns before PG_folio, 1128 ns with this series, and 683 ns wi=
th
> the diff. Order-0 and order-4 don't change. Maybe this could be folded in=
to
> this series instead of doing it later? (I have added the diff I used at t=
he
> end to test, generated by claude)

Great! I will try to incorporate your idea. Instead of adding
prep_rmappable_page(), I might change page_rmappable_folio() to call
prep_compound_head() and prep_compound_tail() and move page_rmappable_folio=
()
inside prep_new_page(). I can also drop page_rmappable_folio_unfreeze()
since folio_ref_unfreeze() will be sufficient.

Thank you for your review and code. :)

>
>>
>>> The DEBUG_VM checks would then have to test only the head instead of th=
e
>>> first and last mapped page, and fsdax could mark all pages at memmap in=
it,
>>> as you already plan.
>>
>>
>>
>>>> +
>>>> +		if (folio_test_large(folio))
>>>> +			folio_set_large_rmappable(folio);
>>>> +	}
>>>>  	return folio;
>>>>  }
>>>>
>>>>
>>>> --=20
>>>> 2.53.0
>>>>
>>>>
>>
>>
>> Best Regards,
>> Yan, Zi
>
>
> diff --git a/mm/compaction.c b/mm/compaction.c
> index 571ab64177ba..b413dcac5559 100644
> --- a/mm/compaction.c
> +++ b/mm/compaction.c
> @@ -1888,16 +1888,17 @@ static struct folio *compaction_alloc_noprof(stru=
ct folio *src, unsigned long da
>  	dst =3D (struct folio *)freepage;
>
>  	post_alloc_hook(&dst->page, order, __GFP_MOVABLE, ALLOC_DEFAULT);
> -	if (order)
> -		prep_compound_page(&dst->page, order);
>  	cc->nr_freepages -=3D 1 << order;
>  	cc->nr_migratepages -=3D 1 << order;
>
>  	if (page_has_movable_ops(&src->page)) {
> +		if (order)
> +			prep_compound_page(&dst->page, order);

movable_ops has no high order pages, so this can be dropped.

>  		set_page_refcounted(&dst->page);
>  		return page_folio(&dst->page);
>  	}
>
> +	prep_rmappable_page(&dst->page, order);
>  	return page_rmappable_folio_unfreeze(&dst->page);
>  }
>
> diff --git a/mm/internal.h b/mm/internal.h
> index ea70b01a1d1b..68874dd4fda0 100644
> --- a/mm/internal.h
> +++ b/mm/internal.h
> @@ -840,17 +840,19 @@ static inline struct folio *page_rmappable_folio(st=
ruct page *page)
>  }
>
>  /*
> - * Turn a freshly allocated, fully prepared page that is still frozen
> - * (refcount 0) into a rmappable folio with a refcount of 1. The folio i=
s
> - * set up before it is unfrozen: speculative references (e.g., GUP-fast)
> + * Turn a freshly allocated page that is still frozen (refcount 0) and a=
lready
> + * has PG_folio set into a rmappable folio with a refcount of 1. PG_foli=
o must
> + * be set before the folio is unfrozen: speculative references (e.g., GU=
P-fast)
>   * can succeed as soon as the refcount is 1.
>   */
>  static inline struct folio *page_rmappable_folio_unfreeze(struct page *p=
age)
>  {
> -	struct folio *folio =3D page_rmappable_folio(page);
> +	struct folio *folio =3D (struct folio *)page;
>
> -	if (folio)
> +	if (folio) {
> +		VM_WARN_ON_FOLIO(!folio_test_rmappable(folio), folio);
>  		folio_ref_unfreeze(folio, 1);
> +	}
>  	return folio;
>  }

this is almost the same as folio_ref_unfreeze(), so can be dropped.

>
> @@ -884,6 +886,15 @@ static inline void prep_compound_tail(struct page *t=
ail,
>  }
>
>  void __prep_compound_page(struct page *page, unsigned int order);
> +void __prep_rmappable_page(struct page *page, unsigned int order);
> +
> +/* Prepare a page of any order as a rmappable folio, with PG_folio set. =
*/
> +static inline void prep_rmappable_page(struct page *page, unsigned int o=
rder)
> +{
> +	__SetPageFolio(page);
> +	if (order)
> +		__prep_rmappable_page(page, order);
> +}

Basically, we clearly separate compound page preparation and rmappable foli=
o
preparation. I think it is an improvement.

<snip>

> diff --git a/mm/page_alloc.h b/mm/page_alloc.h
> index 5a5a90907ec1..d4632e715074 100644
> --- a/mm/page_alloc.h
> +++ b/mm/page_alloc.h
> @@ -57,6 +57,7 @@
>   * alloc_tag_sub_check().
>   */
>  #define ALLOC_NO_CODETAG       0x1000
> +#define ALLOC_RMAPPABLE	       0x2000 /* set PG_folio, needs __GFP_COMP =
*/

I think this new ALLOC_ flag clarifies the allocation intention and is a go=
od addition.

>
>  /* Flags that allow allocations below the min watermark. */
>  #define ALLOC_RESERVES (ALLOC_MIN_RESERVE|ALLOC_HIGHATOMIC|ALLOC_OOM)


Best Regards,
Yan, Zi
