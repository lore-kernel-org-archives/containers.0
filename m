Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366910;
	b=JF7S3D7uJnX5pGaOBaRoexrjWaOFw4W0/w5SMCvuchUhGRhN2fz9hOgTgs2wZZyhAN6A
	 yBOHStj6oD3N/KuUZPWdVhmphwlyo7VZgODZjvY59eUt3VSgFZpPofp0Z1U6XXqbLC7SV
	 A5qZiyd0ZhqrnRYgAdL+z+1kmLOAww3d3dcSmg+2yVsgEX/NjC5oI2rOxziE25/nUawNS
	 LPqAVaDQsJWx2eVci3TqXUJcPlIt6pqip+qRKJx01SXO2no9e1IYA2K/FnmnNGuQIDHKB
	 6lO3JgKA3lUf9d3sPWQZpASy2BAExlBagi5lSZutsMcPa/1o8Gypjs2knJR9oARoryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366910;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BRycKtwZMWJ8AsJCuDxWa5qohmibVdmGcrFqwkVzC7U=;
	b=u4ADqdWADooCJzNprnNORTAgZueibv4ZtYdtgeNSIDgfbN3BTLKtdBUs8zicsJrmB9Nw
	 A+XHqwsMs5iz7Ld6x2e82EAoC2M+d3xiVFrKWBFhHV44OJ2A/n+lAI1W79fQuYAy0emBd
	 XuX18/jUAlfGpGWPJvpF1/ImyKNO23vmxi0LYTLduvS3iH+ZHL6IKlGsh/KFtDBFVzTdD
	 SefPICE6HFjGH5JuUjbDqrGWaRlwV4PsoxK7MWgsnkiq07QUr7fPxJtEgvDXxEAy6JQW2
	 Xb6GGVrDpJLy/PUmoEws2+/gKtNl0mOVI4CsspDPePIf+qvlkuiRL5PIABywWUVEHkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43E3606A322
	for <containers@lists.linux.dev>; Fri,  4 Dec 2026 06:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C43E3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: ad784b48efae11f19a56ed5b684f684d-20261204
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN
	HR_FROM_NAME, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED, SA_EXISTED
	SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS
	CIE_BAD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:53616cd1-d1ba-4b24-bb3e-086e8ca3e918,IP:10,
	URL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:35
X-CID-INFO: VERSION:1.3.19,REQID:53616cd1-d1ba-4b24-bb3e-086e8ca3e918,IP:10,UR
	L:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:35
X-CID-META: VersionHash:7db8b62,CLOUDID:1a835b0f1dcdc322086e5307dfa432bf,BulkI
	D:2612041448212TZS2EZT,BulkQuantity:0,SF:10|66|78|102|127|153|865|898,TC:n
	il,Content:0|15|50|99,EDM:5,IP:-2|1,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,
	BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_IBB
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ad784b48efae11f19a56ed5b684f684d-20261204
X-User: liqiang01@kylinos.cn
Received: from cvdaxia.localdomain [(116.128.244.169)] by mailgw.kylinos.cn
	(envelope-from <liqiang01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1007661074; Fri, 04 Dec 2026 14:48:13 +0800
From: Li Qiang <liqiang01@kylinos.cn>
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Seth Forshee <sforshee@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	linux-fsdevel@vger.kernel.org,
	containers@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Li Qiang <liqiang01@kylinos.cn>
Subject: [PATCH] userns: skip id map lookup for init_user_ns
Date: Fri,  4 Dec 2026 14:47:59 +0800
Message-ID: <20261204064759.49001-1-liqiang01@kylinos.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

init_user_ns has an immutable [0, (u32)-2] identity map, so every u32 id
(including (u32)-1) maps to itself.  Return id directly when
ns == &init_user_ns, matching initial_idmapping(), to avoid smp_rmb()
and the map_id_down()/map_id_up() call.

Results on 256-CPU Hygon C86-4G (CONFIG_USER_NS=y,
CONFIG_MITIGATION_RETHUNK=y):

  getuid()                141.8 -> 128.5 ns    (-9.4%)
  getresuid()             366.1 -> 326.6 ns   (-10.8%)
  setfsuid(-1)            167.1 -> 141.6 ns   (-15.2%)
  fstat() (tmpfs)         437.4 -> 413.0 ns    (-5.6%)
  fstat() (256 threads)   447.3 -> 485.3 Mop/s (+8.5%)
  fstat() (CLONE_NEWUSER) 437.6 -> 437.6 ns    (-0.0%)

Signed-off-by: Li Qiang <liqiang01@kylinos.cn>
---
 kernel/user_namespace.c | 38 ++++++++++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index cd748e1..dbdf827 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -407,6 +407,31 @@ u32 map_id_up(const struct uid_gid_map *map, u32 id)
 	return map_id_range_up(map, id, 1);
 }
 
+/*
+ * The uid, gid and projid maps of init_user_ns are statically initialized
+ * to a single identity extent covering [0, (u32)-2] and can never be
+ * written (proc_*_map_write() rejects namespaces without a parent).  A
+ * lookup in them therefore returns its input unchanged: every valid id maps
+ * to itself and (u32)-1, the only unmapped id, is returned as (u32)-1 which
+ * is exactly the lookup failure value.  As the maps never change, the
+ * smp_rmb() pairing with map_write() is not needed either.
+ */
+static inline u32 userns_map_id_down(const struct user_namespace *ns,
+				     const struct uid_gid_map *map, u32 id)
+{
+	if (ns == &init_user_ns)
+		return id;
+	return map_id_down(map, id);
+}
+
+static inline u32 userns_map_id_up(const struct user_namespace *ns,
+				   const struct uid_gid_map *map, u32 id)
+{
+	if (ns == &init_user_ns)
+		return id;
+	return map_id_up(map, id);
+}
+
 /**
  *	make_kuid - Map a user-namespace uid pair into a kuid.
  *	@ns:  User namespace that the uid is in
@@ -423,7 +448,7 @@ u32 map_id_up(const struct uid_gid_map *map, u32 id)
 kuid_t make_kuid(struct user_namespace *ns, uid_t uid)
 {
 	/* Map the uid to a global kernel uid */
-	return KUIDT_INIT(map_id_down(&ns->uid_map, uid));
+	return KUIDT_INIT(userns_map_id_down(ns, &ns->uid_map, uid));
 }
 EXPORT_SYMBOL(make_kuid);
 
@@ -442,7 +467,7 @@ EXPORT_SYMBOL(make_kuid);
 uid_t from_kuid(struct user_namespace *targ, kuid_t kuid)
 {
 	/* Map the uid from a global kernel uid */
-	return map_id_up(&targ->uid_map, __kuid_val(kuid));
+	return userns_map_id_up(targ, &targ->uid_map, __kuid_val(kuid));
 }
 EXPORT_SYMBOL(from_kuid);
 
@@ -491,7 +516,7 @@ EXPORT_SYMBOL(from_kuid_munged);
 kgid_t make_kgid(struct user_namespace *ns, gid_t gid)
 {
 	/* Map the gid to a global kernel gid */
-	return KGIDT_INIT(map_id_down(&ns->gid_map, gid));
+	return KGIDT_INIT(userns_map_id_down(ns, &ns->gid_map, gid));
 }
 EXPORT_SYMBOL(make_kgid);
 
@@ -510,7 +535,7 @@ EXPORT_SYMBOL(make_kgid);
 gid_t from_kgid(struct user_namespace *targ, kgid_t kgid)
 {
 	/* Map the gid from a global kernel gid */
-	return map_id_up(&targ->gid_map, __kgid_val(kgid));
+	return userns_map_id_up(targ, &targ->gid_map, __kgid_val(kgid));
 }
 EXPORT_SYMBOL(from_kgid);
 
@@ -558,7 +583,7 @@ EXPORT_SYMBOL(from_kgid_munged);
 kprojid_t make_kprojid(struct user_namespace *ns, projid_t projid)
 {
 	/* Map the uid to a global kernel uid */
-	return KPROJIDT_INIT(map_id_down(&ns->projid_map, projid));
+	return KPROJIDT_INIT(userns_map_id_down(ns, &ns->projid_map, projid));
 }
 EXPORT_SYMBOL(make_kprojid);
 
@@ -577,7 +602,8 @@ EXPORT_SYMBOL(make_kprojid);
 projid_t from_kprojid(struct user_namespace *targ, kprojid_t kprojid)
 {
 	/* Map the uid from a global kernel uid */
-	return map_id_up(&targ->projid_map, __kprojid_val(kprojid));
+	return userns_map_id_up(targ, &targ->projid_map,
+				__kprojid_val(kprojid));
 }
 EXPORT_SYMBOL(from_kprojid);
 
-- 
2.43.0

