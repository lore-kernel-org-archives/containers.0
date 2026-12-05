Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796493141;
	b=0pv2JR9ZeTt9nw0jHb/qxuJ2S68gxpvi6FCwpkNyBwdKWMh1vhqZFxmLfNuK7GzvTGMA
	 gFOfuLs5TVF7KJx5XijE6VQN8OuMqK8vQcTNCYHhD8ku6+gUTz51kSau5RN97jzIRoDmc
	 9TH6+9g3VmaHhuCfCrNo4t0TLWsakuJzo5tZgfnW2eWCfgjlwGRmjZQqGL9kYIo6w4JX2
	 J4cNesu80gsUCsjR8doMFYl7Bgfl2dLX5KMn5kEN6FD9G5Lx065/WTCtFAE7uEYSduuRO
	 B5ujdZ0PaEAubTcKH+S+UPCXi0n1fT+uNAp6eW/rvfDuNESzf5rY4c0YxZGrNskCjSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796493141;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ll40ZEvHq2FpSIVJmppWQ9uuy6iuXw8J4LGKUo+FX2U=;
	b=SuOQIftsSMSOgBaN14ulJleBDu6zxhYWRdCK6N57gyYMUyqRrQ6tdo3ZoL5dkFc8tnpe
	 kHSDnMPXrWgnjSA5DX2KuTHJqIFd5jEyzjFSe6wIiiDGMydZ/7oMRk+VZtyofRCWcOGtp
	 au2zgLBd9oH5hhJ5cXRnE0pJDc59YSODeVek/4IV2iQhols+PCq1Rpth7VL0AjVF4ZvFt
	 JfJKjC2BtfHICNjMsAINevrE6K45A7pL0h91BVI8sW6qoAt1wKcWcDVNN9wVkrf2MdPh2
	 Ah029b7vNCujdWmmjJ+HrSSQLw0mH8PyzNd15NJo7ngqQyVABJtdqzhlDm8Okz7bChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CLdtAgLm;
	arc=none smtp.remote-ip=91.218.175.106
Received: from mta0.migadu.com (out-106.mta0.migadu.com [91.218.175.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DA1606A32F
	for <containers@lists.linux.dev>; Sat,  5 Dec 2026 17:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5DA1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CLdtAgLm
X-Envelope-To: containers@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=BNtzJzeXGaS+m03WQz5JkAJHIjzj2iPWtWgVVpxpGzM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796493138; v=1; x=1797097938;
 b=CLdtAgLmeVHXFt/GbQASrGWc62+CnIhxxxKNnyKs8AeGbsO4OxAizXjz9hv5ZsEAFnG2UDG5
 c5q4TjdQrjs5V3X9g3qvd1nlGxpAOfMGGUFsQ633Ia47BQrSCdO0NnVEiLK9FVit4EqCYRnFWwG
 xB8I+HYGf+GlYqYk9dsYSNFc=
X-Envelope-To: containers@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 05c36c5c94c46cba;
	Sat, 05 Dec 2026 17:52:17 +0000
X-Mizu-Trace-ID: 05c36c5c94c46cba
X-Migadu-Flow: FLOW_OUT
Date: Sat, 05 Dec 2026 17:52:14 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Li Qiang <liqiang01@kylinos.cn>, Christian Brauner <brauner@kernel.org>,
 Alexander Mikhalitsyn <alex@amutable.com>
CC: Jan Kara <jack@suse.cz>, Seth Forshee <sforshee@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org,
 containers@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] userns: skip id map lookup for init_user_ns
In-Reply-To: <20261205095025.185272-1-liqiang01@kylinos.cn>
References: <20261205095025.185272-1-liqiang01@kylinos.cn>
Message-ID: <4313D3B8-E5B0-42CA-84A7-147779C0C67F@linux.dev>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 5 December 2026 09:49:48 GMT, Li Qiang <liqiang01@kylinos.cn> wrote:
>Converting a UID, GID or project ID in init_user_ns calls
>map_id_down()/map_id_up(), executes smp_rmb(), and walks a single
>immutable identity extent. Return the input directly in the six
>make_k*() and from_k*() helpers when the namespace is init_user_ns,
>avoiding the call overhead and barrier. For (u32)-1, this returns the
>same value as a failed lookup.
>
>An earlier equivalent version measured on a 256-CPU Hygon C86-4G
>running a 6.6 kernel with user namespaces and return thunks enabled
>gave:
>
>  Workload                     Baseline      Patched     Delta
>  getuid()                     141.8 ns     128.5 ns     -9.4%
>  getresuid()                  366.1 ns     326.6 ns    -10.8%
>  setfsuid(-1)                 167.1 ns     141.6 ns    -15.2%
>  fstat() on tmpfs             437.4 ns     413.0 ns     -5.6%
>  fstat(), 256 threads       447.3 Mop/s  485.3 Mop/s    +8.5%
>  fstat() in a child userns    437.6 ns     437.6 ns      0.0%
>

Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>

>Signed-off-by: Li Qiang <liqiang01@kylinos.cn>
>---
>Changes in v2:
>- Drop the two three-argument wrappers. Check for init_user_ns in each
>  conversion function so the fallback uses that ID type's map (Alex).
>- Drop the long comment (Alex, Bradley) and clarify the (u32)-1 case
>  in the commit message.
>- Identify the 6.6 kernel used for the v1 measurements.

Why even use 6.6 kernel for any measurements, we are in 7.4. could you
provide results for 7.4?

>
>v1: https://lore.kernel.org/r/20261204064759.49001-1-liqiang01@kylinos.cn
>
> kernel/user_namespace.c | 24 ++++++++++++++++++------
> 1 file changed, 18 insertions(+), 6 deletions(-)
>
>diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
>index cd748e1cbace..6bfd7a0d1ad2 100644
>--- a/kernel/user_namespace.c
>+++ b/kernel/user_namespace.c
>@@ -422,7 +422,9 @@ u32 map_id_up(const struct uid_gid_map *map, u32 id)
>  */
> kuid_t make_kuid(struct user_namespace *ns, uid_t uid)
> {
>-	/* Map the uid to a global kernel uid */
>+	if (ns == &init_user_ns)
>+		return KUIDT_INIT(uid);
>+
> 	return KUIDT_INIT(map_id_down(&ns->uid_map, uid));
> }
> EXPORT_SYMBOL(make_kuid);
>@@ -441,7 +443,9 @@ EXPORT_SYMBOL(make_kuid);
>  */
> uid_t from_kuid(struct user_namespace *targ, kuid_t kuid)
> {
>-	/* Map the uid from a global kernel uid */
>+	if (targ == &init_user_ns)
>+		return __kuid_val(kuid);
>+
> 	return map_id_up(&targ->uid_map, __kuid_val(kuid));
> }
> EXPORT_SYMBOL(from_kuid);
>@@ -490,7 +494,9 @@ EXPORT_SYMBOL(from_kuid_munged);
>  */
> kgid_t make_kgid(struct user_namespace *ns, gid_t gid)
> {
>-	/* Map the gid to a global kernel gid */
>+	if (ns == &init_user_ns)
>+		return KGIDT_INIT(gid);
>+
> 	return KGIDT_INIT(map_id_down(&ns->gid_map, gid));
> }
> EXPORT_SYMBOL(make_kgid);
>@@ -509,7 +515,9 @@ EXPORT_SYMBOL(make_kgid);
>  */
> gid_t from_kgid(struct user_namespace *targ, kgid_t kgid)
> {
>-	/* Map the gid from a global kernel gid */
>+	if (targ == &init_user_ns)
>+		return __kgid_val(kgid);
>+
> 	return map_id_up(&targ->gid_map, __kgid_val(kgid));
> }
> EXPORT_SYMBOL(from_kgid);
>@@ -557,7 +565,9 @@ EXPORT_SYMBOL(from_kgid_munged);
>  */
> kprojid_t make_kprojid(struct user_namespace *ns, projid_t projid)
> {
>-	/* Map the uid to a global kernel uid */
>+	if (ns == &init_user_ns)
>+		return KPROJIDT_INIT(projid);
>+
> 	return KPROJIDT_INIT(map_id_down(&ns->projid_map, projid));
> }
> EXPORT_SYMBOL(make_kprojid);
>@@ -576,7 +586,9 @@ EXPORT_SYMBOL(make_kprojid);
>  */
> projid_t from_kprojid(struct user_namespace *targ, kprojid_t kprojid)
> {
>-	/* Map the uid from a global kernel uid */
>+	if (targ == &init_user_ns)
>+		return __kprojid_val(kprojid);
>+
> 	return map_id_up(&targ->projid_map, __kprojid_val(kprojid));
> }
> EXPORT_SYMBOL(from_kprojid);
>
>base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
>

--- Thanks!
